# Chaotic: act, sense, respond

No effective constraints. Cause and effect are not just unknown; there is no time
to find out, because damage is accruing right now. Searching for the right answer
is itself the wrong move. The job is to act first to stop the bleeding, then sense
whether the action helped, then respond by moving the situation somewhere saner.

Typical Chaotic work: production down, data corruption in progress, a security
breach in motion, a cascading failure jumping between services.

**If you sensed Chaotic, stop reading playbooks and open
[modes/incident.md](../modes/incident.md). It is this playbook operationalized.**
What follows is the reasoning behind it.

## How to work

1. **Act to stabilize, not to fix.** Rollback, kill switch, feature flag off,
   isolate the box, revoke the credential, serve the static page. The action does
   not need to be right; it needs to reduce the rate of damage. Any stable state
   beats free fall.
2. **Sense: did the bleeding slow?** One signal (error rate, corruption count,
   breach scope), checked immediately. If no: next stabilizing action. Do not
   attach to your first move.
3. **Respond by walking the situation out of Chaotic.** Stability achieved is not
   the end; it's the exit door. From stable-but-not-understood, the situation is
   Complex: probe to understand what happened. Once understanding converges, it's
   Complicated: analyze properly, write the post-mortem, fix the root cause.
   Chaotic → Complex → Complicated is the path. Skipping straight from "it's
   stable" to "here's the fix" ships a guess.
4. **Command mode is temporary.** During Chaotic, act-first and top-down is
   correct: one person decides, everyone else executes and reports signals. The
   moment stability lands, hand authority back. Leaders who enjoy the chaos
   command style manufacture reasons to stay in it.

## What you are NOT doing

- Not root-causing during the fire. Diagnosis is a Complex/Complicated activity
  and it happens after stability. Every minute spent asking "but WHY is it down"
  while it is still down is a minute of accrued damage.
- Not writing careful analyses, not scheduling meetings, not waiting for consensus.
  Consensus is a luxury of constrained systems.

## The other direction: chaos as a resource

Chaotic moments create a rare opening: old constraints are already broken, so
novel practice can be tried without the usual resistance. The workaround invented
at 3am during the outage is sometimes better than the official procedure it
replaced. During the post-mortem, ask what the emergency improvised, and whether
any of it should be kept on purpose.

## Exit signals

- Damage rate at or near zero and holding: you are in Complex. Begin probing for
  understanding (what do we know broke, what's merely suspected?).
- Anyone suggesting "quick, also refactor X while we're in here": refuse. Scope
  creep during recovery is how you fall back in.
