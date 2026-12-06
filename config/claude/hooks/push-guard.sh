#!/bin/sh
# Every git push asks, except a plain push of an existing non-main branch in a Wargrid checkout:
# routine prompts deaden attention to the ones that matter.
input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // ""')
printf '%s' "$cmd" | grep -Eq '(^|[^[:alnum:]_-])git([[:space:]].*)?[[:space:]]push([^[:alnum:]_-]|$)' || exit 0

decide() {
	printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
	exit 0
}

# shellcheck disable=SC2016
printf '%s' "$cmd" | grep -Eq '^(cd [^;&|`$()<>]+ && )?git push( -q| --quiet| -u| --set-upstream)*( origin( [A-Za-z0-9._/-]+)?)?$' ||
	decide ask "git push needs approval"

dir=$(printf '%s' "$cmd" | sed -n 's/^cd \(.*\) && git push.*/\1/p')
[ -n "$dir" ] || dir=$(printf '%s' "$input" | jq -r '.cwd // "."')
case "$dir" in "~"*) dir="$HOME${dir#\~}" ;; esac
case "$(cd "$dir" 2>/dev/null && pwd -P)" in "$HOME"/projects/wargrid | "$HOME"/projects/wargrid-wt-*) ;; *) decide ask "git push outside Wargrid needs approval" ;; esac

branch=$(printf '%s' "$cmd" | sed -n 's/.* origin \([A-Za-z0-9._/-]*\)$/\1/p')
[ -n "$branch" ] || branch=$(git -C "$dir" branch --show-current 2>/dev/null)
case "$branch" in "" | main | master) decide ask "push to main needs approval" ;; esac
git -C "$dir" show-ref --verify -q "refs/heads/$branch" || decide ask "push of $branch (not a local branch) needs approval"

decide allow "Wargrid branch push: $branch"
