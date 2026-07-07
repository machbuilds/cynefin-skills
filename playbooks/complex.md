# Complex: probe, sense, respond

Cause and effect are only visible in hindsight. There are unknown unknowns.
Interventions change the system, so studying it and acting on it are the same
move, and no expert can predict the outcome from the armchair. The best anyone
can do is run cheap experiments, watch what actually happens, and lean into
what works.

Typical Complex work: will users adopt this feature; why does the distributed
system degrade under this specific load; a heisenbug that vanishes when observed;
performance of a system with feedback loops; anything where "it depends on how
people react."

## How to work

1. **Do not write a spec.** A spec is a prediction. In this domain predictions are
   fiction with formatting. The honest artifact is a probe plan.
2. **Design safe-to-fail probes.** Several, in parallel where possible. Each probe:
   - has a hypothesis ("if we batch the writes, tail latency drops"),
   - is cheap (hours or days, not weeks),
   - fails safely (a failed probe hurts nobody: feature flag, canary slice, shadow
     traffic, spike branch that never merges),
   - has amplification and dampening moves decided IN ADVANCE: what you'll do more
     of if it works, how you'll shut it off if it doesn't.
   If some of your probes aren't failing, they weren't probes. They were a rollout
   with extra steps.
3. **Run the cheapest first.** Information per dollar is the metric. A day of
   shadow traffic beats a month of load-model building.
4. **Sense with real signals.** Metrics, user behavior, error rates. Not opinions,
   not the demo, not "it felt faster."
5. **Respond: amplify or dampen.** A probe that works gets more traffic, more
   investment, a wider flag. A probe that fails gets turned off and its lesson
   written down. Either way you learned something an analysis could not have told
   you.
6. **Watch for emerged order.** After enough probes, patterns stabilize and the
   problem quietly becomes Complicated: you can now predict outcomes. Announce it
   and switch playbooks; probing past that point wastes time.

## What you are NOT doing

- Not writing the big design doc first. Say this out loud to whoever expected one:
  "this is Complex, so a spec would be a guess; here are three probes instead, and
  after they land I'll spec what emerged."
- Not treating the first failed experiment as project failure. Failed probes are
  the purchase price of the map.

## Failure modes

- **Probes that can't fail safely.** If failure would hit users or data, the probe
  is too big. Shrink the blast radius until failure is boring.
- **Analysis cosplay.** Endless modeling of a system whose behavior only exists in
  production. If the model keeps needing "one more variable," stop modeling and
  probe.
- **Success theater.** Running one probe, declaring victory, scaling it 100x. One
  signal is an anecdote. Amplify gradually; the system that surprised you before
  will do it again at scale.

## Exit signals

- Patterns hold across probes and predictions start landing: it's Complicated now;
  spec the rest.
- The system starts actively failing while you probe: it's Chaotic; drop probes,
  open the incident playbook.
