# CLAUDE.md

## Repository Purpose

This is a collection of 67 agent skills for Claude, Claude Code, Claude Cowork, Codex, Cursor, OpenClaw, Hermes Agent and other agentskills.io-compatible agents. Skills provide specialized domain knowledge and frameworks for specific use cases (UX design, marketing, product strategy, sales, operations, positioning, virality, code quality, systems architecture, etc.). Fifteen of them are **metaskills**: fourteen guided journeys that orchestrate the other skills step by step toward a goal, and `hillclimb`, a quality loop that scores what an agent creates against the other skills' rubrics and improves it round by round.

## Repository Structure

Every packaged format is **generated from `.claude-plugin/marketplace.json`** by `scripts/generate-plugins.sh`: same 10 collections, same skill membership, versions tracked automatically.

- `plugins/<collection>/`: one self-contained plugin per collection, plus the all-in-one `plugins/wondelai-skills/`. Each carries an [Agent Plugins](https://agent-plugins.org/) `plugin.json` (with the ChatGPT/Codex listing under `extensions["com.openai"]`), a `.codex-plugin/` manifest (collections only), a `.claude-plugin/` manifest, README, LICENSE, SECURITY.md and icon, which the plugin directories require.
- `.agents/plugins/`, `.cursor-plugin/` and `.grok-plugin/`: marketplace files for Codex, Cursor and Grok Build.
- The branch `claude-directory`: `plugins/` without the files for other tools (`assets/`, `.codex-plugin/`, the root `plugin.json`), and without the README's Install section, because Claude's plugin directory refuses a plugin that carries a second image, a file that names one, or an install command. Its check matches words, so `$X` in a sample sentence can count as a shell variable. `product-strategy` goes there without its icon, because the check sees a pointer to it that nobody has found. The submissions on claude.ai track it; `.github/workflows/claude-directory.yml` builds it, so never commit there.
- `gemini-extension.json`: the Gemini CLI manifest. The skills themselves ship in the archive that the release workflow attaches (`scripts/build-gemini-extension.sh`). It must stay the only asset of a release, or Gemini CLI stops finding it.

Store copy (display name, subtitle, category, starter prompts) lives in `scripts/listings.json`; the per-skill lines in the plugin READMEs come from the "Available Skills" table in `README.md`. The plugin trees contain **copies** of the skills, not symlinks (the Agent Plugins spec requires all paths to resolve inside the plugin root), and the copies drop the Amazon affiliate tag and its disclosure, because plugin directories don't accept advertising. After editing any skill's `SKILL.md` or `references/`, re-run `scripts/sync-ide-skills.sh` to refresh them. Never hand-edit the generated files. Before a release, `claude plugin validate plugins/<name> --profile directory --strict` must pass for every plugin.

## Skill File Format

Each skill has a `SKILL.md` with this structure:

```markdown
---
name: skill-name
description: 'Load before you <three to five concrete jobs>, even with all the facts given. Use for "phrase a user would type" or "another phrase". <The neighbouring job>: sibling-skill.'
license: MIT
metadata:
  author: wondelai
  version: "1.0.0"
---

# Skill Title

Intro paragraph about the framework.

## Core Principle

**Bold opening statement.** Foundation paragraph.

## Working a Case

How to answer someone who brings a concrete situation: 7 to 12 numbered steps in working order, then a short "Before sending, check" list. This is the section that lifts answers most, so it is written for the reply, not for the framework:
- answer the parts asked for, in their order, in the user's words, and explain any framework term you use
- never tell the agent to hide the skill, its method, its steps or its score ("without naming this method", "keep the steps out of the reply", "work silently", "private checklist"): it keeps things from the user, and Snyk reports it on skills.sh as prompt injection (E004, critical). Say what the reply should be instead: plain words, the user's order, no extra sections
- rebuild the figures before advising, and correct wrong beliefs in the material early
- plan the reply at about 85% of any length limit, since answers run over
- general rules only: nothing that makes sense for one industry or one test request, and nothing that hides from the user what was not checked

## Scoring

**Goal: 10/10.** Score with a reproducible rule tied to the Quick Diagnostic that spans the full 0-10 — e.g. `score = round(rows passed / N × 10)` — then spell out the 9-10 / 7-8 / 5-6 / <=3 bands. (Don't write "1 point per row" when there are fewer than 10 rows: the top band becomes unreachable.) End the section with when to show the score: only when the user asked for a score, a rating or an audit, in plain words (a bare "review this" wants the findings and the fix); for any other request, the model uses the score to check its own work or skips it. Every sentence that says to report a score sits under that condition.

## Framework Sections

### 1. First Section

**Core concept:** ...
**Why it works:** ... (only when it states a real mechanism — cut if it just restates the Core concept)
**Key insights:** (bullet list of non-obvious points only)
**Product applications:** (table: Context | Application | Example)
**Copy patterns:** (bullet list with quoted examples)
**Ethical boundary:** ... (only when a concrete, behavior-changing constraint — omit platitudes the model already follows)
See [references/file.md](references/file.md) when <situation> — <what it adds>   (inline when-to-read pointer, at the point of need; no trailing roster)

## Common Mistakes
(Table: Mistake | Why It Fails | Fix)

## Quick Diagnostic
(Table: Question | If No | Action)

## Further Reading
(First the disclosure line, copied word for word from another skill: Amazon requires its middle sentence, and Snyk flags affiliate links without one. `scripts/generate-plugins.sh` matches the line's opening words to remove it from the packaged copies. Then Amazon links with ?tag=wondelai00-20)

## About the Author
(Author bio)
```

Skills adapted from a non-book source (a public style guide or standard, e.g. `technical-documentation`) replace `## About the Author` with `## About the Source` — the same 2-3 sentences plus the source's license and an attribution line; everything else in the template is unchanged.

### Description length

Keep every `description` at or under 290 characters, sibling route included. Claude Code gives the whole skill listing 1% of the context window; with all 67 skills installed on a 1M window it cuts each description at about 300 characters, so anything later (usually the "see sibling-skill" route) never reaches the model.

Open with `Load before you` and the three to five jobs the skill is for, then `even with all the facts given`, then two or three phrases a user would type, then one route. The opening matters: on long requests that carried all their facts, descriptions of the "What it does. Use for…" kind loaded the skill in about 6 of 10 cases, because the model felt able to answer unaided. The same skills loaded every time once the description told it when to load. Leave out book and author names, framework jargon and lists of contents.

### Metaskill Format (the 14 guided journeys)

The 14 metaskills (create/improve/grow × business/website/app, improve-code-quality, remove-technical-debt, design-code-architecture, conversion-optimization, architecture-optimization) are **orchestrators, not book skills** — do not force-fit the book template above (no Scoring or About the Author). Their SKILL.md sections, in order: intro → `## Core Principle` (the journey's sequencing law) → `## Working a Case` (how to answer a direct request without running the journey) → `## Journey Map` (Phase | Skill | Question it answers | Artifact) → `## Operating Rules` (one line saying they apply only to the full guided journey; rules 1–7 word-identical across all 14; rule 8 is the journey-specific guardrail) → `## Intake` → `## Phases` (each phase has six fields: Purpose, Brief (fallback), Invoke, Decide with the user, Artifact, Done when) → `## Optional Phases` → `## Common Mistakes` → `## Completing the Journey` → `## Further Reading` (the disclosure line, then the book behind each phase, with the same tagged link as in that phase's own skill; a phase whose skill has no book, such as ios-hig-design, is left out). Descriptions follow the length rule below; their last sentence routes to a sibling metaskill (a negative trigger) — keep the routing mutually consistent when editing. Metaskills write UPPERCASE artifacts into the *user's project* `docs/` folder; the canonical skeletons and section headings live in [docs/ARTIFACT-REGISTRY.md](docs/ARTIFACT-REGISTRY.md) — artifact headings quoted in phases must match it, and each metaskill's `references/artifact-templates.md` copies the skeletons it creates. The two optimization metaskills (conversion-optimization, architecture-optimization) additionally ship `references/methods.md` — the full per-phase method — so they run standalone when no constituent skill is installed.

### Hillclimb Format (the quality loop)

`hillclimb` is the 15th metaskill and the only one that is not a guided journey: it has no Journey Map, Operating Rules, tracker, or `docs/` artifacts, and the journey contract above does not bind it. Its SKILL.md sections, in order: intro → `## Core Principle` → `## Working a Case` → `## Terms` → `## Scoring` → `## Stakes` → `## The Loop` (eight steps, each ending in **Done when**) → `## Judging` → `## Common Mistakes` → `## Quick Diagnostic` (audits the run, not the artifact) → `## About the Source` → `## Further Reading`. Three things stay in sync when editing it: the tier table in SKILL.md is the single source for targets, lens counts, and round limits (references quote it and never state a different number); the five Purpose rows live in SKILL.md only; and `references/lenses.md` routes artifact types to this repo's skills by slug, so a new skill whose Quick Diagnostic can judge a document, artifact, or UI gets a row there.

## Adding New Skills

1. Create a new folder: `{skill-name}/`
2. Create `SKILL.md` with YAML frontmatter (`name`, `description`) and skill instructions
3. Add `references/` folder with supporting `.md` files (each 1500-3000 words)
4. Add the skill to `README.md`:
   - Add to "Via skills.sh" installation list
   - Add row to "Available Skills" table
   - Add "Skill Details" section (description, About the author, Use when, Example prompts)
   - Add to "Copyright & Disclaimer" section
5. Add the skill's path to `.claude-plugin/marketplace.json` under the appropriate plugin collection (add the `./skill-name` entry only — do **not** hand-pick a version; see Versioning Policy), and update that collection's `description` if its count or scope changed
6. Run `scripts/sync-ide-skills.sh` — regenerates the IDE mirrors (`.claude/.cursor/.windsurf/.pi/.agents`) **and** the plugin trees (`plugins/` + `.agents/plugins/` — Codex and Agent Plugins formats, including the `wondelai-skills` bundle). These are generated; never hand-edit them.
7. If the skill's Quick Diagnostic can judge a document, artifact, or UI, add it to the routing table in `hillclimb/references/lenses.md`.
8. Sync the landing site. The README links every skill to `https://skills.wondel.ai/skills/<slug>/`, and that page exists only after the skill is added to the `skills-landing` repo (`src/data/`, synced by hand) and the site is deployed from there with `bun run deploy`. Until then the link returns 404.

## Versioning Policy

**Auto-increment rule:** When modifying a skill's `SKILL.md` or its `references/` files, always bump the version in the frontmatter:
- Content addition/enhancement → bump MINOR (e.g., `1.0.0` → `1.1.0`)
- Small fix/typo → bump PATCH (e.g., `1.1.0` → `1.1.1`)

Then re-run `scripts/sync-ide-skills.sh` — the `plugins/` trees embed copies of every skill and go stale otherwise.

### Marketplace versions (automated)

The versions in `.claude-plugin/marketplace.json` (top-level `metadata.version` and every `plugins[].version`) are **not** hand-edited. They are auto-synced to the latest GitHub release by `.github/workflows/sync-marketplace-version.yml`, which runs `scripts/sync-marketplace-versions.sh` on each published release (which in turn regenerates the `plugins/` and `.agents/plugins/` trees via `scripts/generate-plugins.sh`) and commits the result to `main`. To ship: bump the affected skills' `SKILL.md` versions, merge, then publish a `vX.Y.Z` GitHub release — the workflow sets all marketplace versions to `X.Y.Z`. To sync without a release, run `scripts/sync-marketplace-versions.sh X.Y.Z` locally.

## Testing

**Validation.** `.github/workflows/validate.yml` runs on every pull request and every push to `main`, and needs no model: the front matter parses (`scripts/build-agent-skills-index.mjs`), the rules above hold (`scripts/validate-skills.mjs`: description length and sibling route, version bump, links to `references/`, collections, the shared operating rules, the affiliate disclosure), and `scripts/sync-ide-skills.sh` changes nothing. To check only the rules locally, commit and run `node scripts/validate-skills.mjs --base origin/main`.

**Evals.** `evals/` holds two `claude plugin eval` suites, `routing/` (does the right skill load) and `tasks/` (does the reply meet the requirements, with and without the skills), and one comparison, `compare/` (how much better are the answers to four long requests per skill, scored blind by three models). Run `routing/` after any change to a description, and `compare/` for a skill whose method you rewrite. Commands and costs are in [evals/README.md](evals/README.md).

The scores on skills.wondel.ai come from `compare/`. After a rewrite that changes how a skill answers, run it again and update that skill's file in `skills-landing/src/content/examples/`.

**Tautological tests considered harmful.** A test that restates the implementation instead of pinning behavior proves nothing: it passes for any code that compiles, fails only when the implementation is edited, and turns every refactor into a test rewrite. Typical shapes — asserting a mock returns what the test told it to return, re-deriving the expected value with the same expression the code under test uses, `expect(CONSTANT).toBe(CONSTANT)`, or snapshotting output nobody read before approving it.

Write tests against observable behavior and hand-computed expected values instead. Delete tautological tests on sight rather than fixing them — they carry no coverage to preserve. This applies to any test written in this repo and to the test examples inside the code-quality skills (`clean-code`, `working-with-legacy-code`, `refactoring-patterns`); a characterization test that pins an *observed* value is not tautological, but one that pins whatever the code recomputes at assert time is.

## Commit Policy

Commit directly to main.
