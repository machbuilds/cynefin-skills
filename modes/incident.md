# Incident mode: the Chaotic-domain commander

Act, sense, respond, in that order, enforced. This mode exists because during a
real fire everyone's instinct is to diagnose, and diagnosis during free fall is
how ten-minute outages become four-hour ones.

## Entry criteria (any one is enough)

- Production is down or materially degraded for real users, now.
- Data corruption or loss is in progress.
- A security breach is active.
- The sensing loop in [SKILL.md](../SKILL.md) returned Chaotic.

If none of these hold, this is not an incident; it's a bug. Route it through the
normal loop (a reproducible bug is usually Complicated).

## While in this mode, the agent enforces

1. **Stabilize before understanding.** First actions come from the stabilization
   menu, not the diagnosis menu: roll back the last change, flip the kill switch,
   disable the feature flag, isolate the failing node, revoke the credential,
   shed load, serve degraded-but-safe. Propose the least-clever action that
   reduces damage fastest. Clever waits.
2. **One action at a time, sensed immediately.** After each action, check one
   signal: is the damage rate falling? Yes: hold. No: next stabilization, without
   attachment to the last one.
3. **Diagnosis requests get deferred, explicitly.** When anyone (including the
   user, including you) asks "but why is it happening?", the answer is: "logged
   for the post-mortem; not while it's bleeding." Keep the running log; curiosity
   is rescheduled, not deleted.
4. **No scope creep.** "While we're in here" is banned. Refactors, upgrades, and
   cleanups proposed mid-incident go to the log.
5. **Tight communication.** Short factual updates on a fixed cadence: what changed,
   what the signal says, what's next. No speculation in updates; speculation reads
   as fact during a fire.

## Exit criteria (both required)

- Damage rate at or near zero, stable across two consecutive checks.
- A named owner agrees the system is stable enough to think.

## On exit: walk back across the domains

Exiting Chaotic does not mean the work is done; it means the work changes domain.

1. **Into Complex:** the system is stable but not understood. Probe: what do we
   know broke versus merely suspect? Reproduce in staging if possible. Hypotheses
   get tested, not asserted.
2. **Into Complicated:** understanding converged. Now the proper analysis: root
   cause, contributing factors, the post-mortem, the real fix built and reviewed
   like normal engineering work.
3. **Harvest the improvisations.** The workaround invented during the fire is
   sometimes better than the official procedure it bypassed. The post-mortem asks:
   what did the emergency teach us on purpose to keep?
4. **Check the cliff you fell off.** Most Chaotic arrivals come from the Clear
   side: something routine met something changed. Name what changed and which
   "routine" assumption hid it; that's the recurrence prevention.
