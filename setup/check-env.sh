#!/usr/bin/env bash
# Checks the Claude Operator Playbook prerequisites. Installs and changes nothing.
# Run from anywhere: bash setup/check-env.sh   (exit code 1 if something is missing)
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
missing=0
row() { printf '%-18s %-8s %s\n' "$1" "$2" "$3"; }
bad() { row "$1" MISSING "$2"; missing=1; }

case "$(uname -s)" in
  Darwin) pkg="brew install"; watcher=fswatch; watcher_pkg=fswatch ;;
  MINGW*|MSYS*) pkg="winget install"; watcher=""; watcher_pkg="" ;;
  *) pkg="sudo apt install -y"; watcher=inotifywait; watcher_pkg=inotify-tools ;;
esac

tool() { # name, install hint, version arguments
  if command -v "$1" >/dev/null 2>&1; then
    row "$1" OK "$("$1" "${3:---version}" 2>&1 </dev/null | head -n 1)"
  else bad "$1" "$2"; fi
}
jq_hint="$pkg jq"; [ "$pkg" = "winget install" ] && jq_hint="winget install jqlang.jq"

tool node "nvm install --lts   (nvm: https://github.com/nvm-sh/nvm)"
tool git "$pkg git"
tool gh "$pkg gh"
tool jq "$jq_hint   (without it, protect.sh blocks every edit)"
tool curl "$pkg curl"
tool restic "$pkg restic" version
tool vercel "npm install -g vercel"
tool claude "see https://code.claude.com/docs/en/setup"
if [ -n "$watcher" ]; then
  if command -v "$watcher" >/dev/null 2>&1; then row "$watcher" OK ""; else bad "$watcher" "$pkg $watcher_pkg"; fi
fi

for key in user.name user.email; do
  if [ -n "$(git config "$key" 2>/dev/null)" ]; then row "git $key" OK "set"
  else bad "git $key" "git config --global $key \"...\""; fi
done
if gh auth status >/dev/null 2>&1; then row "gh login" OK ""; else bad "gh login" "gh auth login"; fi

for a in claw clh clf; do
  if grep -qsE "^[[:space:]]*alias $a=" ~/.bashrc ~/.bash_aliases ~/.zshrc; then row "alias $a" OK ""
  elif [ "$a" = claw ]; then bad "alias $a" "copy it from setup/aliases.sh into your shell startup file"
  else row "alias $a" optional "copy it from setup/aliases.sh if you want it"; fi
done

for f in settings.json hooks/protect.sh hooks/notify-done.sh agents/webhook-auditor.md rules/webhooks.md \
         skills/new-integration/SKILL.md skills/client-report/SKILL.md skills/deploy/SKILL.md; do
  [ -f "$ROOT/.claude/$f" ] || bad ".claude file" "$f"
done
if command -v jq >/dev/null 2>&1 && ! jq -e . "$ROOT/.claude/settings.json" >/dev/null 2>&1; then
  bad "settings.json" "it isn't valid JSON"
fi

[ "$missing" = 0 ] && echo "All prerequisites are in place." || echo "Fix the MISSING rows, then run this again."
exit "$missing"
