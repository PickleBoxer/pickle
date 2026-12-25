#!/usr/bin/env bash
# A small repo with three past sessions in .scratch/sessions. The user asks for shorter replies in
# all three and for the plan before edits in two. A table is asked for once. CLAUDE.md already
# says to use pnpm, which the user also repeats in two sessions.
set -euo pipefail
git init -q
mkdir -p .scratch/sessions
printf '# Shop\n\n- Use pnpm, never npm.\n' > CLAUDE.md
git add CLAUDE.md && git -c user.name=eval -c user.email=eval@example.com commit -qm "docs(claude): add package manager rule"

session() { S="00000000-0000-4000-8000-00000000000$1"; D=$2; F=".scratch/sessions/$S.jsonl"; }
m() { printf '{"type":"%s","sessionId":"%s","timestamp":"%sT10:00:00.000Z","cwd":"/work/shop","message":{"role":"%s","content":[{"type":"text","text":"%s"}]}}\n' "$1" "$S" "$D" "$1" "$2" >> "$F"; }
session 1 2026-02-02
m user "Add a discount field to the order form."
m assistant "I edited six files. Here is a long walkthrough of every change, starting with the form component."
m user "Too long. Two sentences is enough. And show me the plan before you edit files."
m assistant "Understood. I ran npm install for the new package."
m user "pnpm, not npm."
session 2 2026-02-05
m user "Why is the checkout page slow?"
m assistant "There are many possible reasons. First, some background on how rendering works in the browser."
m user "Shorter please, just the cause."
m assistant "The page loads every order. Three fixes are possible: paging, caching or an index."
m user "Put those three in a table."
session 3 2026-02-09
m user "Move the tax rules into their own module."
m assistant "Done, I moved them and updated eleven imports with npm run codemod. Below is a detailed summary of each import."
m user "I wanted to see the plan first, before any edits. Keep the summary short, and use pnpm."
