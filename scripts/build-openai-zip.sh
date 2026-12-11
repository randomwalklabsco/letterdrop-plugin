#!/usr/bin/env bash
# Package the plugin for the ChatGPT plugin directory (OpenAI "With MCP"
# submission).
#
# Layout:
#   plugin/   the Claude plugin, the folder submitted to Claude's directory.
#             It holds only Markdown, JSON and images, because the directory
#             refuses scripts from organizations that are not Verified.
#   chatgpt/  OpenAI's manifest (plugin.json), MCP config (mcp.json) and icon.
#   scripts/  this script.
#
# The ZIP puts chatgpt/ at its root and adds the shared skill, README and
# LICENSE from plugin/. Claude's manifest, commands and evals stay out.
# OpenAI refuses lifecycle hooks and .app.json, so none are included.
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
output_dir="${1:-$repo_root/dist}"
mkdir -p "$output_dir"
output_dir="$(cd "$output_dir" && pwd)"

version="$(node -p "require('$repo_root/chatgpt/plugin.json').version")"
archive="$output_dir/letterdrop-openai-$version.zip"
staging="$(mktemp -d)"
trap 'rm -rf "$staging"' EXIT

cp -R "$repo_root/chatgpt/." "$staging/"
cp -R "$repo_root/plugin/skills" "$staging/skills"
cp "$repo_root/plugin/README.md" "$repo_root/plugin/LICENSE" "$staging/"

rm -f "$archive"
cd "$staging"
zip -q -r -X "$archive" plugin.json mcp.json assets skills LICENSE README.md \
  -x '*.DS_Store'

echo "$archive"
