# Rules for agents working in this repository

This is a public repository: the Letterdrop plugin for Claude. Directory reviewers read the README,
the skill and the listing text, and compare them with the tools the server
at `https://mcp.letterdrop.com/mcp` actually serves.

## When the MCP server's tools change

The tools live in `randomwalklabsco/letterdrop-mcp-server`. Whenever a tool
is added, removed, renamed or changes what it does there, update this
repository in a matching pull request, and the same in
`randomwalklabsco/letterdrop-plugin-chatgpt`:

1. `README.md`: the **Tools** table (one row per served tool, `read` or
   `write` and what it does) and the "Use it to" bullets.
2. `skills/competitor-monitoring/SKILL.md`: the "Which tool" list, and
   "What this connector cannot do".
3. Every claim about what the connector does not do ("does not send email…",
   "writes stay inside Letterdrop") in the README, the skill and the listing
   text in `plugin.json`.
4. Bump `version` in the plugin manifest.

The server README's Tools table is checked against the served tools by a test
in that repository, so it is the list to copy from.

## Data, sources and opt-out

The "Data, sources and opt-out" section is the same text in all three
READMEs. This README is the source of truth: change it here first, then copy it word for word into the `letterdrop-plugin-chatgpt` and `letterdrop-mcp-server` READMEs. Never leave a placeholder such as `[URL]` in it.

## Wording

- Neutral words only: no "LinkedIn", and no likes, comments, follows, posts or
  connections. Say "activity", "reaction", "reply", "content", "profile",
  "social network".
- No internal ticket ids (`GET-1234`), workspace ids, customer names or real
  people's emails.

## Checks before a pull request

```bash
claude plugin validate . --strict
```
