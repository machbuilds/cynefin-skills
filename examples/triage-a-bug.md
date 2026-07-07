# Example: the same bug, two domains, two methods

The differentiation test for this whole pack: one bug report, and how the agent's
behavior forks on a single sensing question. This is the premise-3 check ("behavior
change, not classification") in action.

## The report

> Checkout intermittently returns 500s. Started sometime this week. Maybe 1 in
> 200 requests.

## Fork question (from the sensing loop)

**Can we reproduce it on demand?**

## Branch 1: reproducible → Complicated

> **Domain: Complicated.** It reproduces with a specific cart state, so cause and
> effect are discoverable by analysis; this is known-unknown territory, expert
> work. **What I'm NOT doing:** guessing fixes or restarting things to see if it
> goes away.
>
> Method (sense, analyze, respond):
> 1. Reproduce locally with the failing cart fixture.
> 2. Trace the request: stack trace points at the discount-stacking branch.
> 3. Analysis: two discounts with overlapping validity windows divide by a
>    zero-length interval. Predict: any cart with stacked expiring discounts fails.
> 4. Verify the prediction with a second fixture. It holds.
> 5. Fix, plus a test encoding the analysis. Done.

Spec-shaped work, confident prediction, tests that check the prediction. Analysis
converged because it could.

## Branch 2: not reproducible → Complex

> **Domain: Complex.** It only happens in production, under load, with no pattern
> we can state; interventions (adding logging, changing timeouts) change the
> system's behavior. Cause and effect will only be visible in hindsight. **What
> I'm NOT doing:** writing a confident root-cause analysis or a fix PR today.
> Any such document would be fiction.
>
> Method (probe, sense, respond), three safe-to-fail probes, cheapest first:
> 1. **Probe A** (hours, zero risk): structured logging on the 500 path only,
>    sampled. Hypothesis: the failures cluster on one pod or one upstream.
> 2. **Probe B** (a day, flag-gated): retry-with-jitter on the suspected upstream
>    call for 5% of traffic. Amplify if 500s drop in the cohort; dampen (flag off)
>    if latency degrades.
> 3. **Probe C** (a day, shadow): replay production traffic against staging with
>    connection-pool metrics on. Hypothesis: pool exhaustion at concurrency spikes.
>
> After 48h: A shows clustering on deploys, C shows pool exhaustion during warmup.
> The pattern has stabilized; **reclassifying to Complicated** and doing normal
> analysis on the warmup path.

Note the exit: probes ran until prediction became possible, then the agent said so
and switched playbooks. Probing forever is as wrong as speccing up front.

## Why this example matters

Same ticket text. A classifier would have stamped it "bug" either way. The domain
question ("can we reproduce it?") forked the entire working method: one branch got
analysis and a same-day fix, the other got instrumented probes and an honest "no
fix PR today." That fork is what this pack is for.
