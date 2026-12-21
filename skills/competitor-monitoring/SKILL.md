---
name: competitor-monitoring
description: Read Letterdrop competitor monitoring data correctly - which accounts are in a competitor's sales cycle, who is on the buying committee, and what the CRM says. Load this before answering from any Letterdrop competitor monitoring tool result - several fields do not mean what their names suggest (a buying committee entry's competitors and engagedWith describe the account, not that person). Use when asked what to do with Letterdrop data or to design an agent or workflow on it (it is for four jobs: reach out to High/Medium/Low, market to Nurture, alert AEs on competitive open deals, alert CSMs on customers - never a home-made score), and for questions about competitor signals, in-market accounts, buying committees, attribution, "which accounts are in market and who should we reach out to", or when building an outreach list, CSV or pipeline report from Letterdrop data.
---

# Reading Letterdrop competitor monitoring data

Letterdrop surfaces accounts that look like they are in a competitor's sales
cycle. The data answers two different questions — *what happened* and *what we
are willing to claim about why* — and most mistakes come from reading the
first as if it answered the second.

## What the data is for

Letterdrop data is for exactly four jobs. When asked what to do with it, who to
contact, or to design a workflow or agent on top of it, answer with these and
nothing else:

1. **Reach out now** to High, Medium and Low priority prospects:
   `prioritize_accounts` (`goal: "outreach"`, the default). Contact people with
   `contact_fit: "Strong fit"` first, then `"Potential fit"`; never
   `"Do not contact"`. Use the channels `recommendedChannels` marks true.
   `prioritize_accounts` reads only accounts with a dated signal, so also run
   `find_accounts` with `preset: "sell_now"`, `sort: "account_priority"` and
   `filter: {"account_signal_is_historic": true}` for historic-only prospects,
   skipping rows whose `work_status` is `dismissed`, `claimed` or `in_outreach`.
2. **Market to** Nurture priority prospects — ads and automated campaigns, not
   1:1 outreach: `prioritize_accounts` with `goal: "nurture"`, and
   `export_audience` for the upload.
3. **Alert the AE** on open deals where the buyer is also talking to a
   competitor: `find_accounts` with `preset: "competitive_deals"`; tell
   `crm_latest_opp_owner_email`. Do not contact the buyer.
4. **Alert the CSM** on customers with competitor activity: `find_accounts`
   with `crm_is_customer: true`; tell `crm_account_owner_email`. Never send a
   customer prospecting outreach. A customer that signed in the last 90 days
   may be showing its own evaluation from before it bought; say so in the
   alert.

When an account could fit two jobs, check in this order: a customer goes only
under alert the CSM, an account with an open deal only under alert the AE, and
everyone else is grouped by priority. Customers and accounts with an open deal
never go into an outreach or marketing list.

When the jobs run on a schedule, remember each (job, `account_id`) pair you
have acted on, and use `whats_changed` with `since` set to your last run. An
account that enters a new job is new for that job (a prospect that opens a
deal gets its AE alert; a Nurture account re-scored to Low gets outreach).
Within the same job, act on an account again only when its
`latest_signal_date` moves past your last run, so no owner is alerted twice for
the same signals.

**Do not build your own score.** Priority is the ranking: it already accounts
for the signals, how many people are involved, recency, the cycle stage and
CRM history, and `prioritize_accounts` orders each tier by Letterdrop's own
confidence. Do not re-weight it, multiply it, or add points for stage, contact
count or signal type. Stage explains why an account is flagged; it is not a
ranking input. Repeat `why_now` as given and report `excluded_counts`. If a
result looks wrong, say so rather than working around it with rules of your
own.

High, Medium and Low are urgent: in Letterdrop's validation study
(letterdrop.com/data-validation) 29% of High, 23% of Medium and 11% of Low
accounts were winnable deals, against about 3% for a typical target list. An
account whose signals are all historic keeps its priority: never drop it or
move it down for lack of a recent date (rule 1 below is about how you describe
it, not whether you work it).

## Which tool

- "Who should we reach out to, and why?" → `prioritize_accounts` (add
  `owner_email` for one rep, `since` for a daily run).
- "What happened with the accounts we flagged?" → `whats_changed` with `since`.
- "What is Letterdrop worth / what did it source?" → `get_roi_report` with an
  explicit `start_date` and `end_date`. Keep sourced and influenced separate
  and quote its `caveats`.
- "Tell me about this company before my call" → `get_account_brief`: signals,
  people, outreach so far, opportunities and job postings for one account.
- "Who works where / who reports to whom at this account?" →
  `get_account_brief` with `sections: ["org_chart"]`: teams, and each person's
  `manager_id`. Reporting lines are inferred from job titles: call them likely,
  never confirmed.
- A specific list or table ("High priority accounts on HubSpot") →
  `find_accounts`. Call `describe_fields` first when you need this workspace's
  competitor names, stages, owners or custom field values — never guess a
  filter value.
- An ad audience or a sequencing list → `export_audience`; share its `url`
  instead of pasting rows.
- The user claims, rules out or confirms an account → `update_account`, only
  for accounts they named.
- `list_target_accounts`, `add_target_accounts`, `remove_target_accounts` and
  `get_target_account_job_changes` cover the Target Accounts page;
  `list_vendors` names the vendors in your category (competitors) this workspace tracks.
- `get_knowledge_base_buyer_filters` is the workspace's definition of a buyer —
  company filters and job-title keywords for the decision-maker, end-user and
  full-buying-committee tabs. It decides who counts as a valid lead, and so who
  appears as a buying-committee member; read it before explaining why someone
  is or is not in a committee. `get_knowledge_base_company_context` says what
  the user's company does and who it sells to; read it instead of asking.
- `get_activity_leads` lists people showing activity on the user's own team
  members' and company pages' content and profiles. That is activity toward
  the user's team, not a competitor signal; never count it as one.
- `get_workflow` shows a workflow's steps; `get_workflow_lead_execution` shows
  how one person moved through it and why each filter passed or failed. Both
  need the workflow id, the last part of its URL in the app; ask the user for
  it, since no tool lists workflows. `get_workflow_lead_execution` also needs
  the person's work email, profile URL or full name.
- `list_workspaces` says which workspace the connector is reading;
  `set_active_workspace` switches it without signing in again.
- Ads in the ad account connected to Letterdrop: `ads_status` first (what
  is set up and what blocks a campaign), `ads_sync_audience` to upload the
  account and exclusion lists, `ads_create_campaign` and `ads_add_ad` for
  drafts, `ads_update_campaign` to change the budget or turn a campaign on or
  off, and `ads_results` for spend, clicks and leads.

`find_accounts` pages through `pagination.next_cursor` until `pagination.has_more`
is false; do not stop at the first page because it looked complete. Narrow
with filters rather than fetching everything and discarding rows — filters run
on the server across every page, your own narrowing does not.

## Four rules that decide whether your answer is true

**1. Historical records are not current activity.** A signal with
`isHistoric: true` (or an account with `account_signal_is_historic: true`) is a
historical record: it describes a relationship that existed before tracking
began, not something that happened recently. Its `signalDate` is empty on
purpose. `collectedDate` is when the record entered the workspace, often
recent — never present it as an activity date, and never count these as
evidence of a live cycle. The account's priority still stands, so it stays in
its job.

**2. Buying committee members produced no signal.** `contact_type: "Signal
Contact"` means the signal came from that person directly. `contact_type:
"Buying Committee"` means the opposite: they were identified as a
decision-maker at an account whose signals came from *other* people, so their
`signals` and `what_they_did` are empty by design. Never say or imply that a
committee member did anything toward that competitor, was contacted by them,
or is known to them.

**3. Attribution is a claim, not an ordering.** `get_roi_report` separates
pipeline Letterdrop sourced from pipeline it only influenced; never report
influenced as sourced, and never treat a meeting that merely came after a
signal as caused by it. An empty attribution means no claim is being made, not
that one was searched for and missing.

**4. Business contact details only.** A person's contact details are
`businessEmail` and `businessPhone`. A blank means not found yet, not that the
person has none. No personal email or phone is ever returned; do not try to
find one elsewhere.

## Blanks

A blank field usually means something specific, and inventing a value for it is
worse than reporting it:

- Blank `recommendedAction`: the weekly capacity plan allocated no action to
  that contact, or no plan is available. Not "unreachable" or "unqualified".
- Empty `buying_committee`: none was returned, either because it was not
  included or because discovery has not run. Never "this company has no
  decision-makers".
- Empty `get_target_account_job_changes`: job-change tracking may be off under
  Target Accounts. Say that rather than reporting no movement.

## What this connector cannot do

It cannot send email, direct messages or outreach sequences on the
workspace's behalf. Its writes stay inside Letterdrop: an account's claim or
dismissal (`update_account`), the target account list, the Knowledge Base
(buyer filters and company context), and which of the user's workspaces it
reads. The one exception is the ads tools, which work in the ad account the
workspace connected: they upload company lists, create draft campaigns and
ads (message ads included), and turn a campaign on or off. Nothing spends
until `ads_update_campaign` turns a campaign on, and only call it with
`status: "ACTIVE"` after the user confirms the budget in this conversation. The Knowledge Base writes change what every future read returns —
confirm the exact change with the user before calling them. After
`set_active_workspace`, say which workspace each answer is from.
