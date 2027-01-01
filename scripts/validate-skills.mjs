#!/usr/bin/env node
/**
 * Checks the rules in CLAUDE.md that no generator enforces. The front matter itself
 * is checked by build-agent-skills-index.mjs, and a stale copy by running
 * sync-ide-skills.sh and looking for a diff (.github/workflows/validate.yml runs all three).
 *
 *   node scripts/validate-skills.mjs [--base <ref>]
 *
 * With --base, a skill that changed since <ref> must also have a new version.
 */

import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { join, resolve } from 'node:path';

const MAX_DESCRIPTION = 290; // Claude Code cuts the description at about 300 characters
const root = resolve(import.meta.dirname, '..');
const read = (path) => readFileSync(join(root, path), 'utf8').replaceAll('\r\n', '\n');
const git = (...args) => execFileSync('git', ['-C', root, ...args], { encoding: 'utf8' }).replaceAll('\r\n', '\n');
const DISCLOSURE =
  '*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*';

const problems = [];
const check = (ok, message) => {
  if (!ok) problems.push(message);
};

const slugs = readdirSync(root).filter((dir) => existsSync(join(root, dir, 'SKILL.md')));
const skills = new Map(slugs.map((slug) => [slug, read(`${slug}/SKILL.md`)]));
const frontMatter = (text) => text.split(/^---$/m)[1] ?? '';
const versionOf = (text) => frontMatter(text).match(/^metadata:\n(?:(?: {2}.*)?\n)*? {2}version: "(\d+\.\d+\.\d+)"$/m)?.[1];
const descriptionOf = (text) => {
  const raw = frontMatter(text).match(/^description:(.*)$/m)?.[1].trim() ?? '';
  if (raw.startsWith("'")) return raw.slice(1, -1).replaceAll("''", "'");
  if (raw.startsWith('"')) return raw.slice(1, -1).replaceAll('\\"', '"');
  return raw;
};

for (const [slug, text] of skills) {
  const description = descriptionOf(text);
  check(description.length <= MAX_DESCRIPTION, `${slug}: the description has ${description.length} characters, the limit is ${MAX_DESCRIPTION}`);

  // The description ends by routing the neighbouring job: "Scoring a whole interface: ux-heuristics."
  const sibling = description.match(/(?:: |, see )([a-z0-9-]+)\.$/)?.[1];
  check(sibling && sibling !== slug && skills.has(sibling), `${slug}: the description must end with a route to another skill in this repo, like "<job>: <skill>."`);

  check(versionOf(text), `${slug}: no metadata.version in the form "1.2.3"`);

  for (const [, file] of text.matchAll(/\]\((?:\.\/)?(references\/[^)#\s]+)/g)) {
    check(existsSync(join(root, slug, file)), `${slug}: links to ${file}, which does not exist`);
  }

  // generate-plugins.sh drops the affiliate tag and this line together, so they only work as a pair.
  const disclosed = text.split('\n').includes(DISCLOSURE);
  check(text.includes('tag=wondelai00-20') === disclosed, `${slug}: affiliate links and the disclosure line, word for word, must come together`);
}

// A skill missing from every collection is left out of the packages without an error.
const marketplace = JSON.parse(read('.claude-plugin/marketplace.json'));
const packaged = new Set(marketplace.plugins.flatMap((plugin) => plugin.skills.map((path) => path.replace(/^\.\//, ''))));
for (const slug of slugs) check(packaged.has(slug), `${slug}: not in any collection of .claude-plugin/marketplace.json`);
for (const slug of packaged) check(skills.has(slug), `.claude-plugin/marketplace.json lists ${slug}, which does not exist`);
const versions = new Set([marketplace.metadata.version, ...marketplace.plugins.map((plugin) => plugin.version)]);
check(versions.size === 1, `.claude-plugin/marketplace.json mixes versions: ${[...versions].join(', ')}`);

// The journeys share operating rules 1-7 word for word, apart from the name of their own tracker.
// The metaskills collection holds the journeys, and hillclimb, which is a single loop without phases.
const metaskills = marketplace.plugins.find((plugin) => plugin.name === 'metaskills').skills.map((path) => path.replace(/^\.\//, ''));
const rules = new Map();
for (const slug of metaskills.filter((name) => name !== 'hillclimb' && skills.has(name))) {
  const tracker = `docs/${slug.toUpperCase()}-PLAN.md`;
  const section = skills.get(slug).split(/^## Operating Rules$/m)[1]?.split(/^## /m)[0] ?? '';
  // A rule runs on through its continuation lines, up to the next number.
  const shared = section.match(/^[1-7]\. .+(?:\n+ .+|\n(?!\d+\. ).+)*/gm) ?? [];
  check(shared.length === 7, `${slug}: a journey needs operating rules 1 to 7`);
  rules.set(slug, shared.join('\n').replaceAll(tracker, '<tracker>'));
}
const wordings = Object.groupBy(rules.keys(), (slug) => rules.get(slug));
const [, ...outliers] = Object.values(wordings).sort((a, b) => b.length - a.length);
for (const slug of outliers.flat()) problems.push(`${slug}: operating rules 1-7 differ from the other journeys`);

const base = process.argv[2] === '--base' ? process.argv[3] : undefined;
if (base) {
  const since = git('merge-base', base, 'HEAD').trim();
  const before = new Set(git('ls-tree', '-r', '--name-only', since).split('\n'));
  const changed = new Set(
    git('diff', '--name-only', '--no-renames', since, 'HEAD')
      .split('\n')
      .flatMap((path) => path.match(/^([^/]+)\/(?:SKILL\.md|references\/.+)$/)?.[1] ?? []),
  );
  for (const slug of changed) {
    if (!skills.has(slug) || !before.has(`${slug}/SKILL.md`)) continue;
    const old = versionOf(git('show', `${since}:${slug}/SKILL.md`)) ?? '0.0.0';
    const now = versionOf(skills.get(slug)) ?? '0.0.0';
    check(now.localeCompare(old, 'en', { numeric: true }) > 0, `${slug}: changed, but its version went from ${old} to ${now}`);
  }
}

if (problems.length > 0) {
  console.error(problems.join('\n'));
  process.exit(1);
}
console.log(`${slugs.length} skills follow the rules in CLAUDE.md`);
