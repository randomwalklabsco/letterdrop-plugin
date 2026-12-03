---
description: List the accounts currently showing competitor buying signals, ranked for outreach
argument-hint: "[filter, e.g. 'high priority' or 'signals this month']"
---

List the accounts in the Letterdrop workspace that are showing competitor
buying signals right now.

Filter request from the user: $ARGUMENTS

Use `find_accounts`. Translate the request above into its filters rather than
fetching everything and narrowing afterwards — filters run on the server across
every page. If the request names a value you have not seen in this workspace
(a competitor, stage, owner or custom field value), call `describe_fields`
first rather than guessing at it. Follow `pagination.next_cursor` while
`pagination.has_more` is true.

Present a compact table: company, competitors, priority, cycle stage, latest
signal date, CRM deal status, and how many people produced signals versus how
many are on the buying committee.

Then call out, in a sentence each:

- any account whose signals are all historical records
  (`account_signal_is_historic: true`), which is not current activity
- how many accounts have had no outreach since the signal landed

Say how many accounts matched in total and whether you are showing all of them
or a first page.

Group the accounts by what to do with them, using priority as it is (never a
score of your own). Check in this order, and put each account in one group
only: alert the CSM (customer), alert the AE (open deal), then by priority for
everyone else: reach out now (High, Medium, Low) or market to (Nurture). Never
list a customer or an account with an open deal under reach out now or market
to. For who to contact first at the reach-out-now accounts, use
`prioritize_accounts` and repeat its `why_now`.
