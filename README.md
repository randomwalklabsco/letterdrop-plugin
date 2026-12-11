# Letterdrop plugin

The Letterdrop connector and skill for Claude and ChatGPT.

| Folder | What it holds |
|---|---|
| [`plugin/`](plugin/) | The Claude plugin: manifest, commands, skill, evals and the full [README](plugin/README.md). This is the folder submitted to Claude's plugin directory. |
| [`chatgpt/`](chatgpt/) | The ChatGPT package: OpenAI's `plugin.json`, `mcp.json` and icon. |
| [`scripts/`](scripts/) | `build-openai-zip.sh` builds the ChatGPT upload from `chatgpt/` plus the skill, README and LICENSE in `plugin/`. |

To load the Claude plugin locally:

```bash
claude --plugin-dir plugin
```

To build the ChatGPT ZIP:

```bash
scripts/build-openai-zip.sh
```

## License

MIT
