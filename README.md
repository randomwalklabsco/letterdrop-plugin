# Letterdrop plugin for Claude Code

Find the accounts that are in a competitor's sales cycle right now, see who at
those accounts is involved, and check what your CRM already says about them —
so outreach and ad spend go to the companies that are actually in market.

The plugin bundles the Letterdrop MCP connector with three commands and a
skill, so answers respect what the underlying fields actually mean instead of
guessing from field names.

## Install

```
/plugin marketplace add anthropics/claude-plugins-community
/plugin install letterdrop@claude-community
```

Or from a shell:

```bash
claude plugin marketplace add anthropics/claude-plugins-community
claude plugin install letterdrop@claude-community
```

Then authenticate:

```
/mcp
```

Pick `letterdrop` and complete the browser sign-in. You need a Letterdrop
account; the connector reads the workspace you choose during authorization.

## Commands

| Command | What it does |
|---|---|
| `/in-market-accounts [filter]` | Accounts showing competitor buying signals now, ranked for outreach |
| `/account-brief <company>` | One account in depth: signals, committee, outreach history, CRM state |
| `/buyer-filters [change]` | Show the buyer definition (company size, locations, job-title keywords per tab) that decides who counts as a valid lead; update it only on explicit confirmation |

You do not have to use the commands — plain language works too:

- "Find contacts in the US at companies between 500-5k employees that are not
  already open opportunities or customers that may be evaluating competitors"
- "Which accounts are evaluating competitors this quarter?"
- "Who's on the buying committee at Acme, and have we contacted any of them?"
- "Give me a CSV of high-priority accounts with no outreach since the signal."

## Skill

`competitor-monitoring` loads automatically when the conversation touches this
data. It carries the rules that decide whether an answer is true rather than
merely plausible: buying committee members produced no signal of their own,
and attribution is a claim rather than an ordering of dates.

## Tools

The MCP server provides these tools, one per job, on top of the Letterdrop
API. Most of them map to endpoints in the
[public API docs](https://docs.letterdrop.com); `get_activity_leads` uses an
endpoint that is not documented there yet.

| Tool | Access |
|---|---|
| `prioritize_accounts` | read — who to reach out to now, and why |
| `find_accounts` | read — a filtered list of accounts |
| `get_account_brief` | read — one account in depth |
| `whats_changed` | read — what moved since a date |
| `get_roi_report` | read — deals and pipeline from competitor signals |
| `export_audience` | read — an ad audience or contact list as a CSV link |
| `describe_fields` | read — every field and the values it takes |
| `update_account` | write — claim, dismiss or confirm an account in Letterdrop |
| `list_target_accounts` | read |
| `add_target_accounts` | write |
| `remove_target_accounts` | write — removes target accounts |
| `get_target_account_job_changes` | read |
| `list_vendors` | read |
| `get_knowledge_base_buyer_filters` | read |
| `update_knowledge_base_buyer_filters` | write — replaces the saved lists it is sent |
| `get_knowledge_base_company_context` | read |
| `update_knowledge_base_company_context` | write — replaces the company description |
| `get_activity_leads` | read — people showing activity on your own team's content and profiles |
| `get_workflow` | read — one workflow's steps |
| `get_workflow_lead_execution` | read — how one person moved through a workflow, step by step |
| `list_workspaces` | read |
| `set_active_workspace` | write — switches which of your workspaces the connector reads |

## ChatGPT

The same connector is published to the ChatGPT plugin directory. OpenAI reads
the root `plugin.json` (listing and review cases) and `mcp.json`; build the
upload with `scripts/build-openai-zip.sh`.

## Data, sources and opt-out

### What it returns

Business contact details only, for people at the accounts in your workspace:
name, job title, employer, company domain, public professional profile link,
business email (an address on the employer's domain; consumer mailboxes such as
Gmail are filtered out before anything is returned) and business or direct-dial
phone. Locations are the company's headquarters city and country, never a
person's own. It also returns your own CRM records and your teammates' names
and work email addresses.

For activity toward your own team (`get_activity_leads`), it also returns the
type of interaction, its date, the link to the post it was on, the name of the
teammate or company page it was directed at, and, for a comment, the words the
person wrote. For a workflow run (`get_workflow_lead_execution`), it returns
each step's outcome and the same business contact details for the person; the
step details carry no personal email or phone.

It never returns personal email addresses, personal phone numbers, dates of
birth, home addresses or a person's location. It does not look up new contact
details, contact anyone, or send email, messages or sequences.

### Where the data comes from

1. **Public business-context signals.** Public interactions on professional
   social networks that are directed at a competitor's company or its
   employees: a public reaction or comment on their post, a follow, or a
   connection. Letterdrop records the signal type, the competitor, the date and
   the person's public job title and employer — enough to tell that a company
   may be evaluating a competitor. It does not read private messages, track
   anyone off-platform or across the web, or collect anything outside a
   professional context.
2. **Public activity toward your own team.** Public interactions on
   professional social networks directed at your own teammates or your
   company's pages: a public reaction or comment on their post, a follow, or a
   connection. Letterdrop records the interaction type, the date, the post
   link, the teammate or page it was directed at, the text of a public comment,
   and the person's public job title and employer. The same limits apply: no
   private messages, no off-platform tracking.
3. **Your own CRM.** Accounts, contacts, deals and activity your workspace has
   connected.
4. **Business-contact data providers.** Business email and phone for a
   contact, sourced from [DATA PROVIDERS].

### Legal basis

Letterdrop processes this business contact data on the basis of legitimate
interest in business-to-business sales and marketing (GDPR Art. 6(1)(f) and
its UK equivalent), limited to professional information and assessed against
the interests of the people concerned. For data from your CRM, Letterdrop acts
as your processor and you remain the controller.

### Notice to the people in this data

The people in this data are not Letterdrop users, so Letterdrop tells them
directly: it publishes a notice for people whose data it processes (GDPR
Art. 14) at [NOTICE URL]. The notice explains what is collected, from where,
why, for how long, and how to object.

### Opt out and removal

Anyone can ask to be removed. Use [OPT-OUT FORM URL] or email
[privacy@letterdrop.com]. Letterdrop deletes the person's data from every
workspace within 30 days and adds them to a suppression list, so they are not
collected again. Full details are in the
[privacy policy](https://letterdrop.com/privacy).

## Authentication

OAuth 2.1 with PKCE against `api.letterdrop.com`; no API key to paste and no
credentials stored by the plugin. Grants carry `mcp.read` or `mcp.read
mcp.write` — a read-only grant is never offered a write tool.

## Development

```bash
claude --plugin-dir .          # load this plugin in a session
claude plugin validate .       # manifest, commands, skills
claude plugin validate . --strict
```

Evals live in `evals/`. Run them with `claude plugin eval .`.

## Links

- [Letterdrop](https://letterdrop.com)
- [Documentation](https://help.letterdrop.com/)
- [Privacy policy](https://letterdrop.com/privacy)
- Support: support@letterdrop.com

## License

MIT
