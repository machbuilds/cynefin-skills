# Confusion: decompose and route

You do not know which domain you are in. Maybe the signals genuinely conflict.
Maybe two competent people classify the same situation differently. Maybe you've
reread the sensing table twice and flip-flopped both times. Confusion is not a
failure state; it's the fifth domain, and it has its own move.

**The move: stop trying to classify the whole. Split it into parts and classify
each part.**

## How to work

1. **Notice you're here.** The tells: classification keeps flipping; the team
   argument is really about what KIND of problem this is (one person wants a spec,
   one wants to prototype, one wants to just do it); every summary of the situation
   starts with "well, it depends."
2. **Treat the disagreement as data, not noise.** When two people classify
   differently, both are usually seeing a real part of the situation. The spec
   person is looking at the schema migration (Complicated). The prototype person is
   looking at user adoption (Complex). Neither is wrong about their part.
3. **Decompose.** Break the situation into its constituent pieces: this migration =
   scaffolding (Clear) + schema design (Complicated) + "will the new flow hold up
   under real traffic" (Complex). Write the pieces down.
4. **Route each piece** to its own playbook, and sequence them sensibly (often:
   probe the Complex part FIRST, because its outcome can invalidate the Complicated
   design work).
5. **Re-run the loop per piece.** Each piece gets its own announcement, its own
   method, its own exit signals.

## The danger of unacknowledged confusion

People do not sit with confusion; they default. Under uncertainty, everyone
retreats to the domain where they feel competent: developers start analyzing
(Complicated), managers reach for the checklist (Clear), founders start
improvising (Chaotic-style action). The retreat feels like progress and is
actually a coin flip. If you catch yourself already working before any
classification happened, that was the default, not a decision. Stop and run the
loop.

## What you are NOT doing

- Not picking one domain for the whole thing "to keep it simple." A single label
  on a mixed situation guarantees the method is wrong for part of it.
- Not staying here. Confusion is a routing station, not a residence. The output of
  this playbook is always a list of parts, each with a domain and a next action.

## Exit signal

Every part has a domain and an owner-method. Confusion is resolved not when you
feel certain, but when nothing is left unrouted.
