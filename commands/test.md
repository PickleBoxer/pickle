---
description: Run TDD workflow — write failing tests, implement, verify. For bugs, use the Prove-It pattern.
disable-model-invocation: true
---

Invoke the **test-driven-development** skill (Skill tool, `pickle:test-driven-development`).

For new features:
1. Write tests that describe the expected behavior (they should FAIL)
2. Implement the code to make them pass
3. Refactor while keeping tests green

For bug fixes (Prove-It pattern):
1. Write a test that reproduces the bug (must FAIL)
2. Confirm the test fails
3. Implement the fix
4. Confirm the test passes
5. Check for regressions per the repository's or user's test policy: the full suite, unless the policy defers it

For browser-related issues, also invoke the **browser-testing-with-devtools** skill (Skill tool, `pickle:browser-testing-with-devtools`) to verify with Chrome DevTools MCP.
