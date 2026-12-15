#!/usr/bin/env bash
# .claude/hooks/notify-done.sh — Discord ping when Claude finishes
[ -z "${DISCORD_WEBHOOK_URL:-}" ] && exit 0
MSG="Claude finished a task in $(basename "$CLAUDE_PROJECT_DIR")"
jq -n --arg c "$MSG" '{content: $c}' \
  | curl -s -H "Content-Type: application/json" -d @- "$DISCORD_WEBHOOK_URL" > /dev/null
exit 0
