---
name: handoff
description: Writes the current conversation into a handoff document so a fresh agent or a colleague can continue the work in another session, repo or tool. Takes what the next session is for, and an optional path to save to.
argument-hint: "[what the next session is for] [path to save to]"
disable-model-invocation: true
metadata:
  upstream: mattpocock-skills/skills/productivity/handoff
  upstream-version: 1.3.2
---

# Handoff

Write a handoff document that lets a fresh agent, with none of this conversation, continue the work.

Next session and optional path: $ARGUMENTS

Tailor the document to what the next session is for. Without one, cover the work in progress.

## Rules

- **Write one file, change nothing else.** Don't continue the task, commit, or start another agent.
- **Link, don't copy.** Name specs, plans, ADRs, issues, commits and diffs by path, URL or SHA. Use absolute paths, since the next session may start in another directory. If the reader can't reach a source (a temp file, a local path for a colleague), put what they need from it in the document.
- **Redact** API keys, passwords, tokens and personal data. Say where a needed secret is kept, never its value.
- **Mark what was checked.** Label a claim "verified" only if this session saw it hold, and say how. Label the rest "assumed".

## 1. Check the state

Run `date`, and in a git repo `git status --short --branch` and `git log --oneline -5`. Take the state from this output, not from memory of the conversation. Don't re-run the project's checks: report their last result, and say if files changed since.

## 2. Write the document

Save it to the path the user gave. Otherwise save it as `handoff-<topic>-<YYYYMMDD-HHMM>.md` in the OS temp directory (`$TMPDIR`, else `/tmp`; `%TEMP%` on Windows), not in the workspace. Never overwrite an existing file.

Start with the date and time, the repo path and the branch. Then, leaving out any section with nothing to say:

- **Goal:** what the next session should achieve, and how it will know it is done.
- **State:** what is done, what is in progress, the next step, and which files have uncommitted changes.
- **Decisions:** what was decided and why, and what was tried and dropped, so it isn't tried again.
- **Checks:** the exact commands and their last results, failures included.
- **Open:** unanswered questions, risks, and approvals still needed. An approval given in this conversation does not carry over: list it as one to ask for again.
- **Sources:** the links and paths to read first.
- **Suggested skills:** the skills the next agent should call with the Skill tool, by full name (such as `pickle:test-driven-development`), each with its reason. List a user-only skill as a command for the user to type.

## 3. Tell the reader how to pick it up

End the document with these lines:

> Everything here was true when it was written and may have changed. Check branches, PRs, issues and the working tree before acting on them.
> Start from the next step. Don't redo finished work or reopen decisions without new evidence.
> Check each "assumed" claim before relying on it, and prove the finished result against the goal yourself.

## 4. Hand it over

Read the document once as someone who never saw this conversation, and fix what they couldn't follow. Then reply with:

- the full path, and, if it is in the temp directory, that the OS may clear it, so copy it somewhere durable if the next session isn't soon
- the claims marked "assumed", for the user to correct
- a prompt to paste into the next session, in a code block: `Read <full path> and continue from its next step.`
