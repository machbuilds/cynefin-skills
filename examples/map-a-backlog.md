# Example: mapping a sprint backlog

Input: a team's sprint candidate list, pasted as-is. Output: the domain map and
the schedule it implies. (Names invented; shapes taken from real backlogs.)

## Input

1. Bump Node 20 → 22 across services
2. Add `last_login_at` to the users admin table
3. Design rate limiting for the public API
4. "Users say the app feels slow lately"
5. Migrate billing from Stripe Charges to Payment Intents
6. Fix: CSV export drops rows with commas in names
7. Revamp onboarding (epic, has a 9-page spec)
8. Flaky test: `test_concurrent_checkout` fails ~10% of CI runs

## The map

| # | Item | Domain | Deciding signal | Confidence |
|---|------|--------|----------------|------------|
| 1 | Node 20 → 22 | Clear | done before, changelog read, CI gate exists | high |
| 2 | last_login_at column | Clear | copy of ten existing admin fields | high |
| 3 | Rate limiting design | Complicated | discoverable by analysis; documented options (token bucket vs sliding window); expert tradeoffs | high |
| 4 | "App feels slow" | Confusion | no signal at all yet: could be Clear (missing index), Complicated (profile it), or Complex (perception under mixed load) | low |
| 5 | Stripe migration | Complicated + Complex, split | API mapping is documented analysis; behavior of retries/webhooks under real payment traffic is hindsight-only | medium |
| 6 | CSV comma bug | Clear | reproducible, known class (escaping), certainly a one-liner plus test | high |
| 7 | Onboarding revamp epic | Complex, disguised | 9-page spec full of predictions about user behavior; adoption is hindsight-only | high |
| 8 | Flaky concurrent test | Complex | only fails under scheduler nondeterminism; observation changes it | medium |

## The schedule this implies

- **Clear (1, 2, 6): batch Friday afternoon.** Junior-friendly, interruption-safe.
  The Node bump is the third runtime bump this year: propose a codemod + CI recipe
  so the next one is an hour, not a day.
- **Complicated (3, and 5's API-mapping half): the spec slots.** These two get the
  design docs and the senior review. This is the only place in this sprint where a
  spec is an honest document.
- **Complex (7, 8, and 5's traffic-behavior half): probes, not specs.**
  - Item 7's 9-page spec is the sprint's biggest risk: it reads as a plan but
    predicts user behavior nobody can predict. Recommendation: extract the two
    riskiest assumptions and flag-test them on 5% of signups before building
    against the spec.
  - Item 8: stop rerunning it. Instrument the test with scheduling logs, run it
    500x overnight as a probe.
  - Item 5's webhook behavior: shadow-process events in parallel before cutover.
- **Confusion (4): decompose before estimating.** "Feels slow" gets a 2-hour
  probe (RUM percentiles by page) whose only job is routing it to a real domain.
  Estimating it now would be theater.

## Portfolio shape (the one-paragraph read)

Spec effort is inverted: the epic that can't be specced has nine pages while the
rate limiter that should be specced has none. Two of eight items are automation
overdue. Nothing is Chaotic, which is what a backlog should look like; fires
don't queue.
