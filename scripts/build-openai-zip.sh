#!/usr/bin/env bash
# Package this plugin for the ChatGPT plugin directory (OpenAI "With MCP"
# submission). OpenAI reads the root plugin.json and mcp.json; the Claude
# manifest (.claude-plugin/), slash commands and evals stay out of the ZIP.
# Lifecycle hooks and .app.json are refused by OpenAI, so none are included.
set -euo pipefail

plugin_root="$(cd "$(dirname "$0")/.." && pwd)"
output_dir="${1:-$plugin_root/dist}"
version="$(node -p "require('$plugin_root/plugin.json').version")"
archive="$output_dir/letterdrop-openai-$version.zip"

mkdir -p "$output_dir"
rm -f "$archive"

cd "$plugin_root"
zip -q -r -X "$archive" plugin.json mcp.json assets skills LICENSE README.md \
  -x '*.DS_Store'

echo "$archive"
