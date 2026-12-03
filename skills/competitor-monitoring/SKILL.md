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
   `preset: "sell_now"`, `sort_field: "priority"`. Contact people with
   `contactBucket: "strong"` (Strong fit) first, then `"potential"`; never
   `"weak"` (Do not contact). Use the channels `recommendedChannels` marks true.
2. **Market to** Nurture priority prospects — ads and automated campaigns, not
   1:1 outreach: `preset: "advertising_list"`, `priority: ["nurture"]`.
3. **Alert the AE** on open deals where the buyer is also talking to a
   competitor: `preset: "competitive_deals"`; tell `dealOwnerEmail`. Do not
   contact the buyer.
4. **Alert the CSM** on customers with competitor activity:
   `preset: "customers_at_risk"`; tell `accountOwnerEmail`. Never send a
   customer prospecting outreach. The preset leaves out customers who signed in
   the last 90 days on purpose: their signals are usually their own evaluation
   before they bought.

When an account could fit two jobs, check in this order: a customer goes only
under alert the CSM, an account with an open deal only under alert the AE, and
everyone else is grouped by priority. Customers and accounts with an open deal
never go into an outreach or marketing list.

When the jobs run on a schedule, remember each (job, `companyKey`) pair you
have acted on. An account that enters a new job is new for that job (a
prospect that opens a deal gets its AE alert; a Nurture account re-scored to
Low gets outreach). Within the same job, act on an account again only when
its `lastEngaged` date moves past your last run, so no owner is alerted twice
for the same signals.

**Do not build your own score.** Priority is the ranking: it already accounts
for the signals, how many people are involved, recency, the cycle stage and
CRM history, and sorting by priority orders each tier by Letterdrop's own
confidence. Do not re-weight it, multiply it, or add points for stage, contact
count or signal type. Stage explains why an account is flagged; it is not a
ranking input. If a result looks wrong, say so rather than working around it
with rules of your own.

High, Medium and Low are urgent: in Letterdrop's validation study
(letterdrop.com/data-validation) 29% of High, 23% of Medium and 11% of Low
accounts were winnable deals, against about 3% for a typical target list. An
account whose signals are all historic keeps its priority: never drop it or
move it down for lack of a recent date (rule 1 below is about how you describe
it, not whether you work it).

## Which tool

- `get_competitor_monitoring_table` answers almost everything at the account
  grain: who to contact, what outreach is recommended, and any table, CSV,
  export or report question. Start here.
- `get_competitor_monitoring_account_details` is the drill-down once you have a
  specific company: outreach timeline, classified replies, signals,
  opportunities, full committee.
- `get_knowledge_base_buyer_filters` is the workspace's definition of a buyer —
  company filters (size, industries, HQ locations) and job-title keywords for
  the decision-maker, end-user and full-buying-committee tabs. It decides who counts as a valid lead, and
  so who appears as a buying-committee member on every table row; read it
  before explaining why someone is or is not in a committee.
- `list_workspaces` says which workspace this connector is reading. It is
  pinned to one; reconnecting is what switches it.

## Fetching the whole table

`include` decides both shape and cost. The default — `contacts`,
`custom_columns`, `buying_committee` — is what table, CSV and report questions
need. Add `summary` for the metric cards, `summary_details` for the per-deal
rows behind them, `filter_options` for the values a filter accepts,
`engagements` for a contact's full signal history, `profile_details` for role
and biography text.

Follow `pagination.nextOffset` until `pagination.hasMore` is false. Do not
guess offsets, and do not stop at the first page because it looked complete.

Narrow with `filters` and `search_term` rather than fetching everything and
discarding rows — filters run server-side across every page, your pagination
does not. Call `filter_options` before offering a filter value you have not
seen in the data.

`coverage` reports which contact groups the response actually carries. Check it
before concluding an account has no buying committee.

## Four rules that decide whether your answer is true

**1. Historical records are not current activity.** A contact with
`isHistoricInitialConnection: true` (or an account with
`hasOnlyHistoricInitialConnections: true`) is a historical record: it describes
a pre-existing relationship rather than something that happened recently. Its
timestamps are null on purpose. `collectedDate` is when the record entered the
workspace, often recent — never present it as an activity date, and never count
these as evidence of a live cycle. The account's priority still stands, so it stays in its
job.

**2. Buying committee members produced no signal.** `contactType: 'Engaged
Contact'` (`hasOwnSignal: true`) means the signal came from that person
directly. `contactType: 'Buying Committee'` (`hasOwnSignal: false`) means the
opposite: they were identified as a decision-maker at an account whose signals
came from *other* people. Committee entries still carry `competitors` and an
`engagedWith` value because those describe the account. Never say or imply that
a committee member did anything toward that competitor, was contacted by them,
or is known to them.

**3. Attribution is a claim, not an ordering.** `attribution.verdict` says why
a meeting happened. Only `direct_reply` and `driven` credit Letterdrop with
causing it; never report `assisted` or `detected` as sourced pipeline, and
never treat a meeting that merely came after a signal as caused by it — that is
what `competitive_deal` exists to rule out. An empty verdict means no claim is
being made, not that attribution was searched for and missing.
`priorRecentOutreach` is tri-state: `null` means we could not look, not false.

## Blanks

A blank field usually means something specific, and inventing a value for it is
worse than reporting it:

- Blank `recommendedAction`: the weekly capacity plan allocated no action to
  that contact, or no plan is available. Not "unreachable" or "unqualified".
- Blank custom column: compare the response's `customColumnsUpdatedAt` with the
  account's `customColumnsSyncedConfigAt`. If the account's stamp is missing or
  older, the value is still syncing — say that instead of "no value in the CRM".
- Empty `buyingCommittee`: none was returned, either because `include` did not
  ask or because discovery has not run. Never "this company has no
  decision-makers".
- `existingAccount: null`: the CRM lookup was unavailable. Not the same as
  net-new.

## What this connector cannot do

It reads. It cannot contact anyone on the workspace's behalf, and it cannot
create or run outreach sequences. It has two writes. The buyer-filter definition
changes what every future read of the table returns — confirm the exact titles
with the user before calling it. `set_active_workspace` only changes which of the
user's workspaces later reads come from — say which workspace an answer is from.
