# Example: an incident, commanded

A condensed transcript shape showing incident mode enforcing act-sense-respond,
including the two moments where it refuses a reasonable-sounding request.

## Entry

> **User:** checkout error rate just spiked to 40%, pager going off
>
> **Agent:** Incident mode: entry criteria met (production materially degraded,
> now). **Domain: Chaotic. Stabilize first; diagnosis is deferred.**
> Last change to prod: `pricing-service` deploy 22 minutes ago. Cheapest
> stabilization: roll it back. Doing that before we look at any logs.
> Rolling back now. Signal to watch: checkout error rate, next 3 minutes.

## The refusal that matters (1 of 2)

> **User:** wait, why would pricing cause 500s in checkout? can you check the
> code first?
>
> **Agent:** Logged for the post-mortem, not answering it now: that's a diagnosis
> question and the system is still bleeding at 40%. Rollback is safe regardless
> of whether pricing is the cause; if the error rate doesn't move, we've spent 90
> seconds and learned something. Sense check in 2 minutes.

## Sense, respond

> **Agent:** Error rate 40% → 12% and falling. Rollback helped but hasn't cleared
> it: second signal says a queue of poisoned price-cache entries is still being
> served. Next stabilization: flush the price cache. One action, then sense again.
>
> [2 minutes later] Error rate 0.4%, baseline. Holding for a second consecutive
> check before declaring stable.

## The refusal that matters (2 of 2)

> **User:** while we're in here, the cache TTL config is a mess, want to clean
> that up?
>
> **Agent:** No. Scope creep during recovery is how we fall back in. It's in the
> log for the post-mortem.

## Exit: walking back across the domains

> **Agent:** Two consecutive clean checks; you confirmed stable. Exiting incident
> mode. The work now changes domain, not ends:
>
> **Complex (now):** we know the rollback + flush stopped it; we do NOT yet know
> why the deploy poisoned the cache. Probes: replay the deploy against staging
> with cache-write logging; diff the cache serialization between versions.
>
> **Complicated (after probes converge):** root-cause analysis, post-mortem, the
> real fix as reviewed engineering work.
>
> **Cliff check:** this arrived from the Clear side. The deploy was "routine";
> what changed was a serializer bump inside a transitive dependency. The routine
> deploy checklist assumed serialization compatibility nobody verified. That
> assumption is the recurrence risk, and it goes in the post-mortem as the
> headline, above the bug itself.
>
> **Harvest:** the sampled 500-path logging improvised at minute 6 was more useful
> than our standing dashboards. Proposal for the post-mortem: keep it permanently.
