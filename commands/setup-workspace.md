---
description: Set up a Letterdrop workspace step by step - buyer definition, competitors, where leads go, CRM fields - then turn monitoring on and test lead delivery, each only on explicit confirmation
argument-hint: "[what to set up, e.g. 'send leads to our Clay webhook']"
---

What the user wants set up (may be empty, meaning the whole setup): $ARGUMENTS

Load the `workspace-setup` skill and follow it.

1. Start with `get_setup_status` and show the user which workspace it is and
   where setup stands: what is done, what you can do with them now, and what
   needs a person to sign in (with the link).
2. Work the `todo` steps in order, one call at a time. Ask the user for every
   answer, including which CRM fields to create. Never guess a competitor, a
   destination, a webhook URL or a CRM field.
3. Before `create_crm_fields`, `set_customer_field`, `send_test_lead` and
   `finish_setup` with `confirm: true`, say what the call will do and wait for
   a yes. `finish_setup` also takes the `workspace_id` from the summary the
   user agreed to.
4. After finishing, check the lead format with `send_test_lead` and end with a
   summary: what was set, what a person still has to do, and anything that was
   refused.

If a specific part was requested, do that part and leave the rest as it is.
