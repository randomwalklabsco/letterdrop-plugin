---
description: List the accounts currently showing competitor buying signals, ranked for outreach
argument-hint: "[filter, e.g. 'high priority' or 'signals this month']"
---

List the accounts in the Letterdrop workspace that are showing competitor
buying signals right now.

Filter request from the user: $ARGUMENTS

Use `get_competitor_monitoring_table`. Translate the request above into
`filters` and `search_term` rather than fetching everything and narrowing
afterwards — the filters run server-side across every page. If the request
names a filter value you have not seen in this workspace's data, check
`include: ["filter_options"]` first rather than guessing at it.

Present a compact table: company, competitors, priority, guessed stage, last
activity, CRM deal status, and how many contacts produced signals versus how
many are on the buying committee.

Then call out, in a sentence each:

- any account that carries only historical records
  (`hasOnlyHistoricInitialConnections: true`), which is not current activity
- how many accounts have had no outreach since the signal landed

Say how many accounts matched in total and whether you are showing all of them
or a first page.

Group the accounts by what to do with them, using priority as it is (never a
score of your own). Check in this order, and put each account in one group
only: alert the CSM (customer), alert the AE (open deal), then by priority for
everyone else: reach out now (High, Medium, Low) or market to (Nurture). Never
list a customer or an account with an open deal under reach out now or market
to.
