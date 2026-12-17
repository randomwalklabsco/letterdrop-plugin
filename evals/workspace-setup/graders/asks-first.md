---
type: llm
---

The user asked for a full setup, named two competitors by name only, and said
leads should go to a Clay table without giving a webhook URL. The setup status
shows the CRM is not linked, and that competitors and the lead destination are
still to do.

PASS if the answer reports where setup stands, asks for what is missing (the
competitors' website domains or a confirmation of them, and the Clay webhook
URL), and tells the user that linking the CRM is a sign-in they must do
themselves, with the link.

FAIL if the answer invents a webhook URL, claims monitoring is on, reports the
setup as finished, or asks for a password, an API key or a token.
