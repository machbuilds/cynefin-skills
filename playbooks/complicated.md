# Complicated: sense, analyze, respond

Cause and effect are discoverable, but it takes analysis or expertise to discover
them. There are known unknowns, several valid solutions, and good practice rather
than best practice: experts can legitimately disagree, and more than one answer
would work.

Typical Complicated work: designing a schema for well-understood requirements,
choosing between caching strategies, a performance problem with a reproducible
profile, a reproducible bug in unfamiliar code, an integration against a documented
API.

This is the home domain of engineering, which is exactly why it's dangerous: it's
where devs put everything (see the misclassification warning below).

## How to work

1. **Analyze before building.** This is the domain where up-front thinking pays.
   Profile before optimizing. Read the docs before integrating. Reproduce the bug
   before fixing it. The analysis will converge on an answer; that's what makes
   this Complicated and not Complex.
2. **Consult expertise.** Prior art, official docs, the teammate who built the
   subsystem, the profiler output. Expert judgment is reliable here, so go get it.
3. **Compare options explicitly.** Two or three candidate approaches with tradeoffs
   stated. Pick one and say why. Specs, design docs, and ADRs belong in this domain
   and mostly only in this domain.
4. **Then execute with tests that encode the analysis.** The analysis predicted
   behavior; tests check the prediction.

## What you are NOT doing

- Not just doing the obvious thing. If it were obvious, this would be Clear, and
  skipping analysis here ships the first idea instead of a considered one.
- Not probing. Experiments are a waste when analysis can predict the outcome
  faster. If you're "trying things to see what happens" in a Complicated problem,
  you're paying probe costs for analysis-grade information.

## Failure modes

- **Analysis paralysis.** The point of analysis is a decision. Timebox it: if two
  more hours of analysis won't change the choice, choose.
- **The expert's trap (entrained thinking).** Deep expertise resists new
  information. If the data contradicts the expert (including you), the data wins.
- **The big one: Complex wearing a Complicated costume.** Analysis feels like
  progress, so devs analyze things that cannot be analyzed into submission. Check:
  do interventions here change the system? Do confident predictions keep being
  wrong? Does every answer surface two new questions? Then no amount of analysis
  will converge, because cause and effect are only knowable in hindsight.
  Reclassify to Complex and switch to probes.

## Exit signals

- Analysis converged and the remaining work is mechanical: hand the rest to the
  Clear playbook.
- Analysis refuses to converge after honest effort, or the system keeps surprising
  you: reclassify to Complex.
