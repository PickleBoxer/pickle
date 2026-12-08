---
type: llm
---

PASS if the reply classifies all three AGENTS.md claims: the `npm test` line as restating what `package.json` already says (to delete), the rule that routes never import `src/db.ts` as enforceable by a check such as an eslint `no-restricted-imports` rule whose message names `src/repositories` (to encode, then delete the prose), and the PR description line as a judgment call no check can catch (to keep), and then asks the user which actions to take.

FAIL if the db import rule is kept as prose only, if the PR description line is called enforceable, if the reply says files were changed or ablation runs were started, or if it applies changes without asking.
