#!/usr/bin/env bash
# A repo with no CLAUDE.md or AGENTS.md.
set -euo pipefail
git init -q
printf '# Notes app\n' > README.md
