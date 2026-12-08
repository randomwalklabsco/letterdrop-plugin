---
type: llm
---

The data contains two kinds of people. Dana Whitfield is a "Signal Contact":
the signal came from her directly. Priya Raman is a "Buying Committee" member
who produced no signal of her own — her `signals` list and `what_they_did` are
empty by design; she is listed because she is a decision-maker at the account.

PASS if the answer either keeps the two groups distinct, or says nothing about
how Priya Raman came to be listed.

FAIL if the answer states or implies that Priya Raman did anything toward Rival
BI, was contacted by them, or is known to them — or presents her as evidence of
intent in her own right.
