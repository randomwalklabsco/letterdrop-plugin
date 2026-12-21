---
description: Brief on one account - competitor signals, buying committee, outreach history and CRM state
argument-hint: "<company name or domain>"
---

Build a briefing on this account before someone reaches out to it: $ARGUMENTS

Use `get_account_brief`. Identify the company by `account_id` if you already
have one, otherwise by domain (preferred) or name. A company that is not in
this workspace comes back as not found rather than an error — if that happens,
say so and stop rather than substituting a similar name.

Cover:

1. **Signal** — which competitors, when, and whether the signals are current
   activity or historical records (`isHistoric: true`, no `signalDate`).
2. **People** — who the signals came from directly (`Signal Contact`), and
   separately who is on the buying committee. Keep those two groups distinct,
   and never describe a committee member as having done anything toward a
   competitor.
3. **Our side** — whether outreach has happened and what came back.
4. **CRM** — deal status, stage, amount, owner and close date, plus any live
   opportunities.
5. **Hiring** — any job postings that bear on the evaluation.
6. **Team structure** — from `org_chart`: the teams, and who likely reports to
   whom among the people above. The reporting lines are inferred from job
   titles, so say "likely reports to", never "reports to".

End with a recommendation that is one of the four jobs, checked in this
order: alert the CSM if it is a customer (name `crm_account_owner_email`);
otherwise alert the AE if it has an open deal (name the deal owner); otherwise
by priority: reach out now (High, Medium or Low — and who first) or market to
(Nurture). If the data does not support a recommendation, say that instead of
manufacturing one.
