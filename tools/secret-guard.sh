#!/usr/bin/env bash
# secret-guard.sh - PreToolUse hook: refuse a git commit when the staged diff
# contains a credential-shaped string. Pairs with .claude/rules/secret-hygiene.md
# guard 2 (staged-diff scan). Exit 2 blocks the tool call in Claude Code.
input="$(cat)"
cmd="$(printf '%s' "$input" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))' 2>/dev/null)"
case "$cmd" in *"git commit"*) ;; *) exit 0 ;; esac
pat='(sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{30,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{10,}|[A-Za-z0-9_]*(SECRET|TOKEN|API_KEY|PASSWORD)[A-Za-z0-9_]*=["'"'"']?[A-Za-z0-9/+_-]{16,})'
if git diff --cached 2>/dev/null | grep -E '^\+' | grep -Eq "$pat"; then
  echo "BLOCKED: staged diff contains a credential-shaped string. Unstage it, stub the key, re-commit." >&2
  exit 2
fi
exit 0
