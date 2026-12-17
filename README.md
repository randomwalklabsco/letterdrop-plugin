# Letterdrop for Claude

With Letterdrop, you can ask questions in natural language and get back structured data about the companies evaluating your competitors, the people involved, and what your CRM already says about them. Behind the scenes, your AI assistant calls the Letterdrop API on your behalf, scoped to the workspace you sign in to.

Use it to:

- Prioritize accounts: rank the companies to work this week by competitor signal and timing, with why now and who to contact.
- Brief an account: signals, buying committee, outreach history and CRM deal state in one call.
- Track changes: see which accounts moved since a date.
- Report impact: deals, meetings, pipeline and win rate from competitor signals.
- Build audiences: export an ad audience or contact list as a CSV link.
- Manage targeting: target accounts, buyer filters and your company description.
- Set up a new workspace: answer the setup questions in a conversation, choose where leads go, turn monitoring on and check that a lead arrives in the expected format.
- See engagement with your own team's content, and how a lead moved through a workflow.

Signals support prioritization; they don't guarantee a live deal or purchase.

This plugin bundles the Letterdrop MCP connector with four commands and two skills.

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

Pick letterdrop and complete the browser sign-in. You need a Letterdrop
account; the connector reads the workspace you choose during authorization.

## Commands

| Command | What it does |
|---|---|
| `/in-market-accounts [filter]` | Accounts showing competitor buying signals now, ranked for outreach |
| `/account-brief <company>` | One account in depth: signals, committee, outreach history, CRM state |
| `/buyer-filters [change]` | The buyer definition (company size, locations, job-title keywords per tab) that decides who counts as a valid lead; updated only on explicit confirmation |
| `/setup-workspace [what to set up]` | Setup, step by step: competitors, where leads go, CRM fields, then monitoring on and a test lead, each only on explicit confirmation |

You do not have to use the commands — plain language works too:

- "Find contacts in the US at companies with between 500 and 5,000 employees
  that are not already open opportunities or customers that may be evaluating
  competitors."
- "Which accounts are evaluating competitors this quarter?"
- "Who's on the buying committee at Acme, and have we contacted any of them?"
- "Give me a CSV of high-priority accounts with no outreach since the signal."

## Skill

Our `competitor-monitoring` skill loads when a conversation uses this data. It
explains how we interpret signals, buying-committee membership, and
attribution. A contact can be relevant to a buying committee without producing
a signal personally, and dates alone do not establish which vendor was
evaluated.

Our `workspace-setup` skill loads when you ask to set up Letterdrop. Claude
does the steps it can (the buyer definition, competitors, where leads go, CRM
fields), gives you the link for each sign-in only you can do (Slack, your CRM),
and asks before it turns monitoring on. Turning monitoring on starts
invitations on the professional network to the tracked people at your
competitors, exactly as finishing setup in the app does.

## Tools

Our MCP server exposes focused tools on top of the Letterdrop API. Most map to
endpoints in our public API documentation.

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
| `get_public_profile` | read — anyone's public profile from their profile URL, and their content from the last 90 days |
| `list_workspaces` | read |
| `set_active_workspace` | write — switches which of your workspaces the connector reads |
| `get_setup_status` | read: each setup step, done or to do, and what it needs |
| `create_sign_in_link` | write: gives you the link to sign in to Slack, HubSpot or Salesforce; changes nothing by itself |
| `update_setup` | write: saves setup answers (competitors, roles to track, where leads go) |
| `create_crm_fields` | write: creates the Letterdrop fields you pick in your CRM; a field that exists is left as it is |
| `set_customer_field` | write: sets how a customer is told from a prospect |
| `finish_setup` | write: turns monitoring on, only with your confirmation |
| `send_test_lead` | write: sends one sample lead to your destination |

## Data, sources and opt-out

### What it returns

We return professional business-contact information associated with accounts
in the authorized workspace: name, job title, employer, company domain, public
professional profile URL, work email, and business or direct-dial phone when
available. We filter out consumer email domains such as Gmail. Location
information is limited to company headquarters city and country. We also
return the customer's own connected CRM records and its teammates' names and
work email addresses.

For activity involving our customer's team (`get_activity_leads`), we return
the interaction type and date, the content URL, the teammate or company page the
activity was directed at, and the text the person wrote when present. For a
workflow run (`get_workflow_lead_execution`), we return each step's outcome and
the person's professional business-contact details; workflow step details do
not include email addresses or phone numbers.

We do not collect home addresses, personal contact details, financial
information, government identifiers, or information about a person's private
life. We do not collect or infer sensitive categories such as health,
religion, political opinions, or trade-union membership; if we receive that
kind of information accidentally, we remove it. The MCP connector reads and
updates Letterdrop data in your workspace. It does not contact people or send
email, messages, or sequences.

### Where the data comes from

1. We build account-level signals from public business information that may
   indicate vendor use or evaluation. Sources include RFPs and procurement
   documents, 10-Ks, job postings, DNS records, subprocessor lists and
   data-processing agreements, articles, press releases, news, podcasts, and
   public social posts indexed by search engines. We use Tavily, Parallel,
   Exa, and Firecrawl to discover and inspect public pages, and review public
   job boards such as Greenhouse and Ashby. We score these signals to
   prioritize accounts; they are probabilistic and do not by themselves prove
   a purchase is underway.
2. Your connected CRM. We process the accounts, contacts, deals, and activity
   your organization chooses to connect. We do not use one customer's CRM data
   to build records for other customers.
3. Professional contact information. Our licensed providers are Exa and Blitz.
   We may use FullEnrich for optional work-email enrichment. We do not use
   customer CRM data as a source for this market data.

### Legal basis, customer-data boundaries, retention, and security

For professional information in our market data, we determine the purposes
and means of processing and act as controller. We rely on legitimate
interests under GDPR Article 6(1)(f): operating our market-intelligence
service and helping customers understand their markets. We have documented a
balancing assessment and can provide a summary on request. For data a
customer sends from its CRM or another connected system, that customer
decides what is shared and why, and we act as processor. We use customer data
only to provide the service; we do not use it to build records for other
customers or train models that serve other customers. We retain market data
while it remains current and useful, check records periodically, and delete
records we can no longer verify. Connected-system data is retained according
to the customer's settings, and for 30 days after disconnection. We protect
data with encryption in transit and at rest, access controls, regular review,
and independent testing at least annually. We are SOC 2 Type II certified; our
report and bridge letter are available under NDA, and our DPA and
subprocessor list are available through our trust center.

### Notice to the people in this data

We publish our privacy notice at https://letterdrop.com/privacy. It explains
the information we handle, its sources and purposes, our retention practices,
the rights available to people whose professional information appears in our
market data, and how to contact us. We act as controller for this market
data; individuals may contact us directly at privacy@letterdrop.com.

### Opt out and removal

Anyone may request access, correction, deletion, or restriction of their
professional information, or object to its use, by emailing
privacy@letterdrop.com. We will remove the record from our market data and
customer results, notify customers who already received it, and action the
request within 30 days. Our privacy notice describes this process:
https://letterdrop.com/privacy.

## Authentication

Sign-in uses OAuth 2.1 with PKCE against `api.letterdrop.com`. There is no API
key to paste, and the plugin stores no credentials. Grants carry `mcp.read` or
`mcp.read mcp.write` — a read-only grant is never offered a write tool.

## Development

```bash
claude --plugin-dir .          # load this plugin in a session
claude plugin validate .       # manifest, commands, skills
claude plugin validate . --strict
```

Evals live in `evals/`. Run them with `claude plugin eval .`

## Links

- Privacy notice: https://letterdrop.com/privacy
- Terms of Service: https://letterdrop.com/terms
- Security overview and trust center: https://letterdrop.com/security |
  https://letterdrop.trust.site (We are SOC 2 Type II certified. Our security
  and privacy resources include data-retention, access-control, and
  incident-management policies. Request the SOC 2 report, bridge letter, DPA,
  and subprocessor list through the trust center.)
- Public-source methodology: https://letterdrop.com/enablement/how-letterdrop-works
- API docs: https://docs.letterdrop.com
- Privacy: privacy@letterdrop.com
- Support: support@letterdrop.com

## License

MIT
