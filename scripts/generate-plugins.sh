#!/usr/bin/env bash
#
# generate-plugins.sh — mirror the Claude plugin marketplace into the OpenAI
# Codex plugin standard AND the Agent Plugins standard (agent-plugins.org),
# so Codex users and any Agent Plugins-conforming client get the same
# collections.
#
# SINGLE SOURCE OF TRUTH: .claude-plugin/marketplace.json (collections, skill
# membership, versions, metadata). This script regenerates, from it:
#
#   plugins/<collection>/plugin.json                 # Agent Plugins v1.0.0 manifest, with the
#                                                    #   ChatGPT/Codex listing under extensions
#   plugins/<collection>/.codex-plugin/plugin.json   # Codex plugin manifest
#   plugins/<collection>/.claude-plugin/plugin.json  # Claude plugin manifest (plugin directory)
#   plugins/<collection>/skills/<skill>              # real COPIES of repo-root skills
#   plugins/<collection>/README.md, LICENSE, SECURITY.md, assets/icon.png
#   plugins/wondelai-skills/                         # all-in-one plugin (every skill;
#                                                    #   no .codex-plugin/, not in the Codex marketplace)
#   .agents/plugins/marketplace.json                 # Codex marketplace (collections only)
#   .cursor-plugin/marketplace.json                  # Cursor marketplace (collections only)
#   .grok-plugin/marketplace.json                    # Grok Build marketplace (collections only)
#   gemini-extension.json                            # Gemini CLI extension (all skills; the
#                                                    #   skills ship in the release archive, see
#                                                    #   scripts/build-gemini-extension.sh)
#
# Store copy (display name, subtitle, category, starter prompts) comes from
# scripts/listings.json; the one-line summary per skill comes from the table in
# README.md.
#
# Skills are copied, not symlinked: the Agent Plugins spec requires every
# package path to resolve inside the plugin root, so out-of-root symlinks
# would be skipped by conforming clients. Re-run this script after editing
# any skill so the copies don't go stale.
#
# Codex resolves a marketplace entry's source.path relative to the REPO ROOT
# (not the .agents/plugins/ dir), so plugin dirs live at repo-root plugins/ —
# matching real-world multi-harness marketplaces. See:
#   https://developers.openai.com/codex/plugins/build
#   https://agent-plugins.org/
#
# Fully generated and idempotent: safe to re-run. Invoked by
# scripts/sync-ide-skills.sh (skill set or content changed) and
# scripts/sync-marketplace-versions.sh (version changed) so the generated
# plugins always track the Claude side.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

SRC=".claude-plugin/marketplace.json"
PLUGINS_DIR="plugins"
MP_DIR=".agents/plugins"
MP="$MP_DIR/marketplace.json"
LISTINGS="scripts/listings.json"
CURSOR_MP=".cursor-plugin/marketplace.json"
GROK_MP=".grok-plugin/marketplace.json"
GEMINI="gemini-extension.json"
SITE="https://skills.wondel.ai"
AP_SCHEMA="https://agent-plugins.org/schemas/1.0.0/plugin.schema.json"
BUNDLE_NAME="wondelai-skills"

[[ -f "$SRC" ]] || { echo "Error: $SRC not found (run from the skills repo root)" >&2; exit 1; }
command -v jq >/dev/null || { echo "Error: jq is required" >&2; exit 1; }

# The all-in-one bundle shares the plugins/ namespace with the collections.
jq -e --arg b "$BUNDLE_NAME" '[.plugins[].name] | index($b) == null' "$SRC" >/dev/null \
  || { echo "Error: a collection is named '$BUNDLE_NAME' — clashes with the bundle dir" >&2; exit 1; }

# Every plugin needs store copy that fits the limits of the plugin directories.
jq -e --slurpfile l "$LISTINGS" --arg b "$BUNDLE_NAME" '
  [ (.plugins[].name, $b) as $n | $l[0].plugins[$n] as $c
    | select(($c == null)
        or (($c.displayName | length) > 30) or (($c.shortDescription | length) > 30)
        or (($c.prompts | length) != 3) or any($c.prompts[]; length > 128))
    | $n ] as $bad
  | if $bad == [] then true else error("missing or too long store copy in listings.json: \($bad | join(", "))") end' \
  "$SRC" >/dev/null || exit 1

# Listing shown by ChatGPT and Codex (https://developers.openai.com/plugins).
interface_json() { # <plugin name> <long description>
  jq --arg n "$1" --arg long "$2" --arg site "$SITE" '.plugins[$n] | {
    displayName, shortDescription,
    longDescription: ([$long, .detail] | map(select(. != null)) | join("\n\n")),
    developerName: "Wondel.ai",
    category,
    capabilities: [],
    websiteURL: $site,
    supportURL: "https://github.com/wondelai/skills/issues",
    privacyPolicyURL: "https://wondel.ai/privacy",
    termsOfServiceURL: "https://wondel.ai/terms",
    defaultPrompt: .prompts,
    brandColor: "#E84D1A",
    composerIcon: "./assets/icon.png",
    logo: "./assets/icon.png"
  }' "$LISTINGS"
}

# README, license, icon and the Claude manifest: what plugin directories require
# in the plugin folder itself. Reads <dir>/plugin.json and <dir>/skills/.
finish_plugin() { # <plugin dir>
  local dir="$1" name desc iface sk row
  name="$(jq -r .name "$dir/plugin.json")"
  desc="$(jq -r .description "$dir/plugin.json")"
  iface="$(interface_json "$name" "$desc")"

  mkdir -p "$dir/.claude-plugin" "$dir/assets"
  cp LICENSE SECURITY.md "$dir/"
  cp assets/icon.png "$dir/assets/icon.png"
  cp assets/icon.png "$dir/.claude-plugin/icon.png"
  jq --argjson i "$iface" 'del(."$schema") + {
      displayName: $i.displayName, icon: "./.claude-plugin/icon.png", documentationUrl: $i.websiteURL, supportUrl: $i.supportURL,
      privacyPolicyUrl: $i.privacyPolicyURL, termsOfServiceUrl: $i.termsOfServiceURL
    }' \
    "$dir/plugin.json" > "$dir/.claude-plugin/plugin.json"
  if [[ -f "$dir/.codex-plugin/plugin.json" ]]; then
    jq --argjson i "$iface" '. + {interface: $i}' "$dir/.codex-plugin/plugin.json" > "$dir/tmp.json"
    mv "$dir/tmp.json" "$dir/.codex-plugin/plugin.json"
  fi
  jq --argjson i "$iface" '. + {extensions: {"com.openai": {interface: $i}}}' "$dir/plugin.json" > "$dir/tmp.json"
  mv "$dir/tmp.json" "$dir/plugin.json"

  # The packaged copies carry plain book links: several directories reject
  # plugins that contain advertising, and an affiliate tag can count as one.
  # Without the tag the links pay nothing, so the disclosure goes too.
  find "$dir/skills" -name '*.md' -type f -exec perl -0pi -e 's/\?tag=wondelai00-20//g; s/^\*Disclosure by the publisher, Wondel\.ai:[^\n]*\n\n//mg' {} +

  {
    jq -r '"# \(.displayName)\n\n\(.longDescription)\n\n## Try it\n\n\(.defaultPrompt | map("- " + .) | join("\n"))\n"' <<<"$iface"
    if [[ "$name" == "$BUNDLE_NAME" ]]; then
      printf '## Install\n\n```bash\nnpx skills add wondelai/skills --all --global\n```\n'
    else
      printf '## Install\n\nIn Claude Code:\n\n```text\n/plugin install %s --marketplace wondelai/skills\n```\n' "$name"
    fi
    printf '\nOther tools: [installation guide](https://github.com/wondelai/skills#installation).\n\n'
    printf '## Skills\n\nThe assistant loads a skill by itself when your request matches it. You can also ask for one by name.\n\n| Skill | What it is for |\n| - | - |\n'
    for sk in "$dir"/skills/*/; do
      sk="$(basename "$sk")"
      row="$(awk -F ' [|] ' -v s="| [$sk](" 'index($0, s) == 1 { print $2; exit }' README.md)"
      [[ -n "$row" ]] || { echo "Error: no row for '$sk' in the Available Skills table of README.md" >&2; exit 1; }
      printf '| [%s](%s/skills/%s/) | %s |\n' "$sk" "$SITE" "$sk" "$row"
    done
    printf '\n## What it runs and sends\n\nNothing. The plugin contains Markdown instructions only: no hooks, no MCP servers, no executables, no accounts and no telemetry.'
    [[ -d "$dir/skills/harness-audit" ]] && printf ' The `harness-audit` skill can suggest an optional open-source command-line scanner, [@wondelai/harness-audit](https://github.com/wondelai/harness-audit), which runs locally; the skill also works without it.'
    [[ -d "$dir/skills/create-app" ]] && printf ' When a guided journey needs a skill you do not have, it offers the command that installs it from the public wondelai/skills repository and waits for your answer.'
    printf '\n\n## Support and license\n\nQuestions and problems: [GitHub issues](https://github.com/wondelai/skills/issues). MIT license. The skills summarize and apply ideas from published books and guides. Wondel.ai is independent of their authors and publishers, and none of them endorses these skills.\n'
  } > "$dir/README.md"
}

# This script fully owns these generated paths (the bundle lives under plugins/ too).
rm -rf "$PLUGINS_DIR" "$MP_DIR"
mkdir -p "$PLUGINS_DIR" "$MP_DIR"

# 1) Codex marketplace manifest — one entry per Claude collection (bundle excluded).
jq '{
  name: .name,
  interface: { displayName: "Wondel.ai Skills" },
  plugins: [ .plugins[] | {
    name: .name,
    source: { source: "local", path: ("./plugins/" + .name) },
    policy: { installation: "AVAILABLE", authentication: "ON_USE" },
    category: $l[0].plugins[.name].category
  } ]
}' --slurpfile l "$LISTINGS" "$SRC" > "$MP"

# Cursor marketplace: the same collections, same directories.
mkdir -p "$(dirname "$CURSOR_MP")"
jq '{
  name, owner,
  metadata: { description, version: .metadata.version },
  plugins: [ .plugins[] | {
    name, source: ("plugins/" + .name), description, version, author, homepage, repository, license, keywords,
    logo: "assets/icon.png"
  } ]
}' "$SRC" > "$CURSOR_MP"

# Grok Build marketplace. Grok also reads .claude-plugin/marketplace.json, but it
# ignores the skill lists there and installs whatever it finds at the repo root.
mkdir -p "$(dirname "$GROK_MP")"
jq '{
  name, description, owner,
  plugins: [ .plugins[] | {
    name, description, version, author, homepage, license, keywords, category,
    source: { type: "local", path: ("./plugins/" + .name) }
  } ]
}' "$SRC" > "$GROK_MP"

# Gemini CLI extension manifest: the gallery reads it from the repo root.
jq --arg n "$BUNDLE_NAME" '{ name: $n, version: .metadata.version, description }' "$SRC" > "$GEMINI"

# 2) One dual-format plugin dir per collection:
#    Codex, Agent Plugins and Claude manifests + skill copies.
count="$(jq '.plugins | length' "$SRC")"
total_copies=0
for i in $(seq 0 $((count - 1))); do
  name="$(jq -r ".plugins[$i].name" "$SRC")"
  pdir="$PLUGINS_DIR/$name"
  mkdir -p "$pdir/.codex-plugin" "$pdir/skills"

  # Reuse the collection's Claude metadata; point skills at the bundled dir.
  jq ".plugins[$i]
      | {name, version, description, license, keywords, repository, homepage}
      + {skills: \"./skills/\"}
      | with_entries(select(.value != null))" "$SRC" > "$pdir/.codex-plugin/plugin.json"

  # Agent Plugins v1.0.0 manifest — skills are discovered under skills/, so the
  # schema (additionalProperties: false) allows no skills/category/source keys.
  jq --argjson i "$i" --arg s "$AP_SCHEMA" '.plugins[$i]
      | { "$schema": $s, name, version, description, author,
          homepage, repository, license, keywords }
      | with_entries(select(.value != null))' "$SRC" > "$pdir/plugin.json"

  # Copy each member skill from its repo-root dir (spec: no out-of-root symlinks).
  while IFS= read -r sk; do
    sk="${sk#./}"; sk="${sk%/}"   # no trailing slash: BSD cp -R src/ copies contents, not the dir
    if [[ ! -f "$sk/SKILL.md" ]]; then
      echo "  warn: skill '$sk' (collection $name) has no SKILL.md — skipping" >&2
      continue
    fi
    cp -R "$sk" "$pdir/skills/$sk"
    total_copies=$((total_copies + 1))
  done < <(jq -r ".plugins[$i].skills[]" "$SRC")
  finish_plugin "$pdir"
done

# 3) All-in-one Agent Plugin: every unique skill across all collections.
bdir="$PLUGINS_DIR/$BUNDLE_NAME"
mkdir -p "$bdir/skills"

jq --arg s "$AP_SCHEMA" --arg n "$BUNDLE_NAME" '
  { "$schema": $s,
    name: $n,
    version: .metadata.version,
    description: .description,
    author: (.owner + {url: "https://wondel.ai"}),
    homepage: "https://github.com/wondelai/skills",
    repository: "https://github.com/wondelai/skills",
    license: "MIT" }
  | with_entries(select(.value != null))' "$SRC" > "$bdir/plugin.json"

bundle_copies=0
while IFS= read -r sk; do
  sk="${sk#./}"; sk="${sk%/}"
  if [[ ! -f "$sk/SKILL.md" ]]; then
    echo "  warn: skill '$sk' (bundle $BUNDLE_NAME) has no SKILL.md — skipping" >&2
    continue
  fi
  cp -R "$sk" "$bdir/skills/$sk"
  bundle_copies=$((bundle_copies + 1))
done < <(jq -r '[.plugins[].skills[]] | unique | .[]' "$SRC")

finish_plugin "$bdir"

# Copies must ship clean — strip Finder droppings picked up from source dirs.
find "$PLUGINS_DIR" -name '.DS_Store' -type f -delete

# 4) Validate: well-formed JSON, zero symlinks anywhere in the generated tree,
#    and every bundled skill has a regular-file SKILL.md.
for pj in "$MP" "$CURSOR_MP" "$GROK_MP" "$GEMINI" "$PLUGINS_DIR"/*/.c*-plugin/plugin.json "$PLUGINS_DIR"/*/plugin.json; do
  jq -e . "$pj" >/dev/null || { echo "Error: invalid JSON: $pj" >&2; exit 1; }
done
links="$(find "$PLUGINS_DIR" -type l -print 2>/dev/null || true)"
[[ -z "$links" ]] || { echo "Error: symlinks in generated tree (Agent Plugins spec requires real files):" >&2; echo "$links" >&2; exit 1; }
for sd in "$PLUGINS_DIR"/*/skills/*/; do
  [[ -f "${sd}SKILL.md" ]] || { echo "Error: missing SKILL.md in $sd" >&2; exit 1; }
done

echo "Generated $count plugins ($total_copies skill copies) + $BUNDLE_NAME bundle ($bundle_copies skills) + $MP"
