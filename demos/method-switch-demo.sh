#!/usr/bin/env bash
# Replays the cynefin-skills method-switch fork for a demo recording.
# Real outputs from the 2026-07-07 smoke tests (Claude Haiku via the plugin,
# Codex CLI reading the pack). Typed-effect pacing tuned for a ~45s clip.

set -euo pipefail

type_line() {          # simulate typing
  local s="$1"; local i
  for ((i=0; i<${#s}; i++)); do printf '%s' "${s:$i:1}"; sleep 0.018; done
  printf '\n'
}

say() { printf '%b\n' "$1"; }
pause() { sleep "$1"; }

BOLD=$'\033[1m'; DIM=$'\033[2m'; CYAN=$'\033[36m'; MAG=$'\033[35m'
YEL=$'\033[33m'; GRN=$'\033[32m'; RST=$'\033[0m'

clear
say "${DIM}# cynefin-skills: the same ticket, two domains, two methods${RST}"
say "${DIM}# github.com/machbuilds/cynefin-skills${RST}"
pause 1.6

say ""
say "${BOLD}The ticket:${RST} checkout intermittently returns 500s, ~1 in 200 requests."
pause 2.2

say ""
say "${MAG}${BOLD}Fork question (the cynefin sensing loop): can we reproduce it?${RST}"
pause 2.4

say ""
say "${CYAN}${BOLD}── Branch 1: reproduces locally ──────────────────────────${RST}"
pause 0.8
type_line "$ claude \"use the cynefin skill: checkout 500s, reproduces with a specific cart state\""
pause 1.2
say ""
say "${BOLD}Domain: Complicated.${RST} Reproducible, so cause and effect are"
say "discoverable by analysis. Expert work."
pause 1.8
say ""
say "${YEL}What I'm NOT doing:${RST} guessing fixes or restarting things."
pause 1.6
say ""
say "Method: ${BOLD}sense, analyze, respond${RST}"
say "  1. Reproduce with the failing cart fixture"
say "  2. Trace it: discount-stacking branch, zero-length validity window"
say "  3. Predict, verify with a second fixture, fix + test. ${GRN}Same day.${RST}"
pause 3.2

say ""
say "${CYAN}${BOLD}── Branch 2: production-only, under load ─────────────────${RST}"
pause 0.8
type_line "$ claude \"use the cynefin skill: checkout 500s, cannot reproduce, prod-only, under load\""
pause 1.2
say ""
say "${BOLD}Domain: Complex.${RST} Cause and effect only visible in hindsight."
pause 1.8
say ""
say "${YEL}What I'm NOT doing:${RST} writing a root-cause analysis today."
say "Specs assume analysis can predict the outcome. Here it can't."
pause 2.2
say ""
say "Method: ${BOLD}probe, sense, respond${RST} (safe-to-fail, cheapest first)"
say "  1. Sampled telemetry on the 500 path      ${DIM}(hours, zero risk)${RST}"
say "  2. Retry-with-jitter behind a 5% flag     ${DIM}(amplify or flag off)${RST}"
say "  3. Shadow-replay traffic against staging  ${DIM}(cannot charge cards)${RST}"
pause 3.0
say ""
say "Exit: predictions start holding, ${BOLD}reclassify to Complicated${RST}, spec the rest."
pause 2.4

say ""
say "${GRN}${BOLD}Same ticket. One sensing question. Two entirely different agents.${RST}"
pause 1.2
say ""
say "${BOLD}/plugin marketplace add machbuilds/cynefin-skills${RST}"
say "${DIM}Works in Claude Code, Codex, Cursor, Gemini, or any system prompt.${RST}"
pause 12.0
