---
name: workspace-setup
description: Set up a new Letterdrop workspace in a conversation - the buyer definition, the competitors and roles to track, where leads go (Slack, HubSpot, Salesforce or a webhook such as Clay), Letterdrop's CRM fields, turning monitoring on, and checking that a lead arrives in the expected format. Load this when the user asks to set up, onboard, configure or finish setting up Letterdrop, to choose where leads are sent, or to test lead delivery.
---

# Setting up a Letterdrop workspace

You can do most of the setup yourself with the Letterdrop tools. A few steps
are sign-ins that only a person can do in a browser. Your job is to do the
first kind, hand the second kind to the right person with the link, and never
guess an answer that belongs to the user.

## The loop

1. Call `get_setup_status`. It names the workspace (`workspace_name`,
   `workspace_id`) and lists every step as `done` or `todo`. Tell the user
   which workspace you are setting up.
2. Take the first `todo` step.
   - `needs_person: true`: a browser sign-in. Give the user the step's link
     (`connect_url`, or `setup_url` on some workspaces) and the `next_step`
     text, and wait until they say it is done. When the step also names
     `sign_in_tool` (the CRM and Slack do), you can hand over a direct sign-in
     link instead: see "Sign-in links" below.
   - It names a `tool`: ask the user for the answer, then call that tool.
3. Call `get_setup_status` again and repeat until `ready_to_finish` is true.

Make one call at a time and wait for its answer. Two saves that both change
where leads go can undo each other.

If the user has more than one workspace, call `list_workspaces` first and
confirm which one to set up.

## The steps

| Step | Who | How |
|---|---|---|
| `crm` | a person | Sign in to HubSpot or Salesforce with the link from `create_sign_in_link`, or at `connect_url`. |
| `buyer_filters` | you | `update_knowledge_base_buyer_filters`: the Full Buying Committee's job titles, excluded keywords and countries, plus company sizes, industries and HQ countries. |
| `who_we_sell_to` | you | `update_knowledge_base_company_context`. |
| `competitors` | you | `update_setup` with `competitor_domains` and `tracked_roles`. |
| `lead_destination` | you | `update_setup` with `lead_destination` and its details. |
| `slack` | a person | Sign in to Slack with the link from `create_sign_in_link`, or at `connect_url`. Needed only when leads go to Slack. |
| `monitoring` | you, after a yes | `finish_setup`. |

For the buyer definition and the who-we-sell-to answer, draft from the
company's website and what the user tells you, show the draft, and save it
only after they agree.

## Sign-in links

`create_sign_in_link` returns the link the Letterdrop app's own button opens
for Slack, HubSpot or Salesforce. The user approves in that system and lands
back in Letterdrop.

- Ask first which CRM they use, and for Salesforce whether it is a sandbox
  (`salesforce_sandbox: true`). Do not guess.
- Give `sign_in_url` to the user in this conversation and nowhere else.
  Whoever opens it attaches their own account to the workspace.
- Say how long it works (`expires_in_minutes`: 10 for Slack, 30 for
  Salesforce). If it has run out, ask for a new one.
- `letterdrop_login_required: true` (HubSpot): the user must already be signed
  in to Letterdrop in that browser, as someone who can manage the CRM.
- It is refused when that integration is already in place (for a CRM, when
  either CRM is). Replacing one is done in Letterdrop on the Integrations
  page: give the user that page instead.
- When the user says they are done, call `get_setup_status` again and check
  that the step reads `done`.

## Asking for the answers

Ask for one thing at a time, in the user's words, and offer the choices:

- **The buyer.** Read `get_knowledge_base_buyer_filters` first: a new
  workspace may already hold a generated definition, so show what is there
  and ask what to change.
  - The people go in `full_buying_committee`: job title keywords for everyone
    involved in a buying decision (`job_titles`), keywords to leave out
    (`excluded_job_titles`) and the countries those people are in
    (`locations`). Competitor monitoring reads this tab only, and it is the
    only one the app shows in a workspace that uses just competitor
    monitoring. Titles saved to `decision_makers` or
    `individual_contributors` do not reach it, so do not put the buyer there.
  - The companies go in `company_filters`: sizes, industries and HQ
    countries.
  - The step stays `todo` until the committee has job titles.
- **Competitors.** Ask which companies they lose deals to. The tool takes
  website domains (`gong.io`), not names or page addresses, so confirm each
  domain. The user's own company is refused.
- **Roles to track.** `account_executive`, `sales_engineer`,
  `sales_leadership`, `customer_success`. Account executives are the usual
  start. Extra titles go in `tracked_job_titles`. If the user picks none,
  every standard role is tracked (the status shows
  `tracks_all_standard_roles: true`), so say so instead of leaving it
  unsaid.
- **Where leads go.** `slack`, `hubspot`, `salesforce` or `webhook` (Clay, a
  spreadsheet, their own endpoint).
  - Slack: after the sign-in, call `get_setup_status` with
    `include: ["slack_channels"]`, let the user pick a channel, and send its id
    as `slack_channel_id`. A channel created in the last few minutes may not
    be listed yet: wait a few minutes and read the list again.
  - A CRM: ask which record to write (`contact`, or `lead` on Salesforce) and
    who should own it (`account_owner`, `one_person` or `round_robin`), and
    send that as `crm_delivery`.
  - A webhook: ask the user to paste the URL. Never make one up, and never
    send the URL anywhere but `update_setup`. Tell them the URL receives
    three kinds of row once setup finishes: each competitor deal, plus a row
    for each raw signal (a person newly linked to a tracked competitor
    seller) and for each buying-committee contact found. A competitor deal
    row has no `webhook_type`; the other two do (`saved_search`,
    `external_lead`). A Clay table that should hold only deals needs a
    filter on that.

`update_setup` keeps everything you do not send, so save each answer as you
get it.

## When a CRM is linked

Call `get_setup_status` with `include: ["crm_fields", "customer_field"]`.

- If some Letterdrop fields do not exist yet, list them and let the user
  choose which to create. Send exactly those names to `create_crm_fields` in
  `fields`; there is no create-everything call. It changes the CRM's schema,
  so wait for a yes. It never changes a field that already exists.
- Ask how their team marks a customer. The default reads won deals. If they
  use a field on the company record (for example `lifecyclestage` is
  `customer`), set it with `set_customer_field` after they confirm the field
  and its values.

## Turning monitoring on

`finish_setup` without `confirm` changes nothing and returns the workspace's
name and id and the saved answers. Show the user that summary, name the
workspace, and say plainly what finishing does:

- monitoring turns on and leads start arriving at the destination;
- Letterdrop starts finding the tracked people at the competitors, and
  invitations to them go out on the professional network from the seats
  linked to the workspace.

Call `finish_setup` with `confirm: true` and the summary's `workspace_id`
only after the user says yes in this conversation. A yes to an earlier
question does not count, and neither does a yes for another workspace: if the
tool answers that the workspace changed, read the status again, show the new
summary and ask again. If it answers that the workflows could not be built,
monitoring is still off and you can try again.

If `finish.workflows` comes back `kept_existing`, the workspace already had
competitor workflows. They stay as they are (a paused one stays paused) and
the saved destination was not put on them. Give the user
`finish.workflow_url` and ask them to check that the workflow is on and where
its delivery step sends.

## Checking the lead format

1. `get_setup_status` with `include: ["sample_lead"]` shows the exact shape of
   a delivered lead. Show the user the keys they will receive.
2. Tell the user a sample is about to arrive, then call `send_test_lead`.
   - Webhook: `http_status` is what their endpoint answered. Compare the
     `sample` you sent with what arrived (in Clay, one new row whose columns
     match the keys). `failure_reason: "refused"` means their endpoint
     answered with an error; `"unreachable"` means it did not answer.
     The test never carries the workspace's key (`placeholder_key: true`),
     so an endpoint that checks the `api-key` header refuses the test while
     real leads go through. Say that instead of calling the destination
     broken. The test goes straight to the saved URL: if finishing answered
     `kept_existing`, it does not prove the existing workflows deliver
     there.
   - Slack: `delivered` is null because the channel cannot be read from here.
     Ask the user to confirm the message appeared. Wait two minutes before a
     second Slack test: a repeat inside that time is dropped.
   - A CRM: one real test record is written. Give the user `record_url`, ask
     them to check its owner and fields, and remind them to delete it.

## When to stop and ask a person

- A step has `needs_person: true`. Only a person can sign in.
- A tool answers that this sign-in cannot edit workspace settings. Ask the
  user to have a workspace admin run the setup.
- The plan does not include a competitor or a CRM destination. Say so and
  point them at their Letterdrop contact. Do not try another route.
- A webhook URL, a Slack channel or a CRM field is refused. Repeat the reason
  as given and ask for a corrected value.
- Setup is already finished. Those settings are changed in Letterdrop itself.

Never ask for a password, an API key or a token, and never sign in for the
user.

## Finish with a summary

End every setup conversation with:

- what is set (competitors, roles, destination, CRM fields, customer rule);
- what was turned on, and when the user approved it;
- what a person still has to do, with the link for each;
- anything that was refused, and why;
- whether the test lead arrived in the expected format.
