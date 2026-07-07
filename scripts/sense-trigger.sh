#!/bin/sh
# UserPromptSubmit hook: make the sensing loop fire mechanically instead of
# hoping the model self-triggers (it doesn't, headless or on small models).
#
# stdin: Claude Code hook JSON ({session_id, cwd, prompt, ...}).
# stdout on exit 0 is added to the model's context.
#
# Behavior:
# - Incident-shaped prompt: always nudge toward incident mode.
# - Other nontrivial-shaped prompt: nudge once per session, then stay quiet.
# - Anything else: silent. A nudge longer than the task would be theater.

input=$(cat)

# Prompt already mentions cynefin: the skill is being invoked; stay quiet.
case "$input" in *[Cc]ynefin*) exit 0 ;; esac

# Best-effort prompt extraction; fall back to the whole payload. A rare false
# positive costs one short context line, so crude parsing is acceptable.
prompt=$(printf '%s' "$input" | sed -n 's/.*"prompt"[[:space:]]*:[[:space:]]*"\(.*\)".*/\1/p')
[ -n "$prompt" ] || prompt="$input"

incident='prod is down|production is down|outage|sev ?1|everything is (broken|down|failing)|on fire|data loss|site is down|all requests fail'
nontrivial='intermittent|flaky|root cause|debug|triage|migrat|refactor|architect|redesign|how should (i|we)|approach for|plan (for|out|the)|investigate|backlog|prototype|spike|degrad|heisenbug|not sure (how|where|why)'

if printf '%s' "$prompt" | grep -qiE "$incident"; then
  printf '%s\n' "This prompt looks like a live incident. Load the cynefin skill's incident mode (modes/incident.md): act-sense-respond. Stabilize first; diagnosis waits."
  exit 0
fi

sid=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$sid" ] || sid="nosession"
marker="${TMPDIR:-/tmp}/cynefin-nudge-$sid"
[ -e "$marker" ] && exit 0

if printf '%s' "$prompt" | grep -qiE "$nontrivial"; then
  : > "$marker" 2>/dev/null || true
  printf '%s\n' "This prompt looks like nontrivial work. Before picking a method, run the cynefin skill's sensing loop (SKILL.md): classify the domain (Clear, Complicated, Complex, Chaotic, Confusion) from the cause-and-effect question, announce it with reasoning, then visibly switch method. If a cynefin-map.md exists in this repo, read it first."
fi
exit 0
