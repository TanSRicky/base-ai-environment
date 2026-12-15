#!/usr/bin/env bash
# .claude/hooks/protect.sh — blocks edits to secrets and migrations
if ! command -v jq >/dev/null; then
  echo "Blocked: install jq so this hook can check edits." >&2; exit 2
fi
FILE=$(jq -r '.tool_input.file_path // empty')
FILE=${FILE//\\//}   # Windows paths use backslashes
case "$FILE" in
  *.env.example) exit 0 ;;   # the template is safe to edit
  *.env|*.env.*|*/secrets/*|*/migrations/*)
    echo "Blocked: $FILE is protected. Ask the human to change it." >&2
    exit 2 ;;
esac
exit 0
