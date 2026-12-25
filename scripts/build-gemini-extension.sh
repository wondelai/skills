#!/usr/bin/env bash
#
# build-gemini-extension.sh — pack the Gemini CLI extension for a GitHub release.
#
# Gemini CLI loads an extension's skills from skills/<name>/, while this repo
# keeps them at its root, so the release carries a ready-made archive. Gemini
# downloads the asset of the latest release when it is the only one attached:
# never attach a second asset to a release.
#
# Usage: scripts/build-gemini-extension.sh [OUTPUT.tar.gz]

set -euo pipefail

cd "$(dirname "$0")/.."
out="${1:-wondelai-skills.tar.gz}"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

cp gemini-extension.json LICENSE "$stage/"
cp plugins/wondelai-skills/README.md "$stage/"
cp -R plugins/wondelai-skills/skills "$stage/skills"
tar -czf "$out" -C "$stage" gemini-extension.json LICENSE README.md skills
echo "Built $out ($(find "$stage/skills" -name SKILL.md | wc -l | tr -d ' ') skills, version $(jq -r .version gemini-extension.json))"
