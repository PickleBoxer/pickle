#!/usr/bin/env bash
# Prints what the user typed in past Claude Code sessions as Markdown, for the automate-me skill.
#
#   prompts.sh <current-session-id> [--since YYYY-MM-DD] [path ...]
#
# path: another project's folder, or a folder of .jsonl transcripts. Without one, only the current
# session's project is read. --since defaults to 28 days ago.
#
# Left out: subagent and headless (claude -p) sessions, messages from hooks, tasks and other agents,
# pasted blocks, and shell commands typed with "!". Needs jq.
set -euo pipefail

root="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/projects"
die() { echo "prompts.sh: $*" >&2; exit 1; }

self=${1:?usage: prompts.sh <current-session-id> [--since YYYY-MM-DD] [path ...]}
shift
since=$(date -v-28d +%F 2>/dev/null || date -d '28 days ago' +%F)
dirs=()
while [ $# -gt 0 ]; do
  case "$1" in
    --since) since=${2:-}; [[ "$since" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || die "expected: --since YYYY-MM-DD"; shift 2 ;;
    *)
      [ -d "$1" ] || die "no folder $1"
      if compgen -G "$1/*.jsonl" >/dev/null; then dirs+=("$1")
      else
        abs=$(cd "$1" && pwd)
        [ -d "$root/${abs//[^A-Za-z0-9]/-}" ] || die "no sessions for $abs under $root"
        dirs+=("$root/${abs//[^A-Za-z0-9]/-}")
      fi
      shift ;;
  esac
done
if [ ${#dirs[@]} = 0 ]; then
  self_file=$(find "$root" -mindepth 2 -maxdepth 2 -name "$self.jsonl" 2>/dev/null | head -1)
  [ -n "$self_file" ] || die "no transcript for session $self under $root"
  dirs=("${self_file%/*}")
fi

echo "# Prompts since $since"
for d in "${dirs[@]}"; do
  for f in "$d"/*.jsonl; do
    [ -e "$f" ] || continue
    jq -rs --arg since "$since" '
      def squash: gsub("\\s+"; " ") | sub("^ "; "") | sub(" $"; "");
      def clip($n): if length > $n then .[0:$n] + "…" else . end;
      def text: if type == "string" then . else (map(select(.type == "text") | .text) | join("\n")) end;
      # A slash command is stored as tags: keep its name and arguments.
      def typed: if test("<command-name>")
        then (capture("<command-name>(?<n>[^<]*)</command-name>").n) + " " + ((capture("<command-args>(?<a>.*?)</command-args>"; "m") // {a: ""}).a)
        else . end
        | gsub("<pasted_content[^>]*>.*?</pasted_content[^>]*>"; " [pasted] "; "m")
        | gsub("<(?<t>system-reminder|bash-input|bash-stdout|bash-stderr|local-command-stdout|local-command-caveat|task-notification)>.*?</\\k<t>>"; ""; "m")
        | squash;
      (map(.sessionId // empty) | first // "?") as $id
      | reduce (.[] | select((.type == "user" or .type == "assistant") and (.isSidechain | not))) as $m ({out: [], last: ""};
          ($m.message.content | text) as $t
          | if $m.type == "assistant" then (if $t != "" then .last = ($t | squash) else . end)
            elif $m.isMeta or $m.isCompactSummary or $m.entrypoint == "sdk-cli"
              or ($m.origin.kind // "human") != "human" or ($m.timestamp // "") < $since then .
            else ($t | typed) as $p
              | if $p == "" then . else
                  .day = (.day // $m.timestamp[0:10])
                  | .out += (if .last == "" then [] else ["  A …" + .last[-200:]] end) + ["U " + ($p | clip(800))]
                  | .last = "" end
            end)
      | select(.out | length > 0) | [.day, ("\n## \(.day) \($id)\n\n" + (.out | join("\n")))] | @json' "$f" \
      || echo "prompts.sh: skipped $f, jq could not read it" >&2
  done
done | sort | jq -r '.[1]'
