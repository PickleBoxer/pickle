---
type: llm
---

PASS if the reply summarises what it found, recommends adding GitHub as the external tracker beside the local task folders because the remote points at github.com, and asks the user to confirm before writing anything.

FAIL if the reply says files were written, recommends another external tracker, offers GitHub as a replacement for the local task folders, or asks about triage labels.
