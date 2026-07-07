# Map mode: the domain X-ray

The user gives you a body of work: a backlog, an issue list, a TODO file, a project
plan, a sprint. Classify every item by Cynefin domain and hand back a map that
changes how the work gets scheduled.

Trigger phrases: "map this backlog", "classify these issues", "cynefin map",
"which of these need specs", or the user pointing this skill at any list of work.

## Procedure

1. **Enumerate.** List every distinct work item. If an item is really several
   (a "revamp auth" ticket hiding a migration, a redesign, and an unknown), split
   it and say you split it.
2. **Classify each item** using the sensing table in [SKILL.md](../SKILL.md). For
   each: domain, the one signal that decided it, and confidence (high/medium/low).
   Low-confidence classifications go to Confusion for decomposition rather than
   getting a guessed label.
3. **Output the map** as a table:

   | # | Item | Domain | Deciding signal | Confidence |
   |---|------|--------|----------------|------------|

4. **Add the per-domain schedule**, which is the point of the exercise:

   - **Clear items**: batch them. They're interruptible filler work, safe for the
     newest teammate or the cheapest model. If any category recurs, propose the
     automation instead of the Nth manual pass.
   - **Complicated items**: these get the specs, the design reviews, the expert
     time. Schedule them as focused blocks. This is where senior attention pays.
   - **Complex items**: no specs. Convert each into its first safe-to-fail probe
     and schedule the probe, not the item. Flag any Complex item currently
     disguised as a well-specced epic; those specs are fiction.
   - **Chaotic items**: should not exist in a backlog (fires don't queue). If one
     is genuinely live, everything else waits; open
     [incident mode](incident.md).
   - **Confusion items**: decompose before estimating. An unroutable item is
     unestimatable by definition; any number attached to it is theater.

5. **Name the portfolio shape.** One paragraph: is this backlog analysis-heavy,
   probe-starved, automation-overdue? The common finding: most "planning" effort
   is being spent writing specs for Complex items (waste) while Clear items each
   get re-solved by hand (also waste).

6. **Offer to persist the map** as `cynefin-map.md` at the project root (or
   `docs/` if the root is off-limits). One offer, user decides. This turns a
   one-off answer into the project's standing domain map: committed, reviewable
   in PRs, readable by teammates and by any agent in a later session.

   Format:

   ```markdown
   # Cynefin map

   Updated: YYYY-MM-DD

   | # | Item | Domain | Deciding signal | Confidence | Since |
   |---|------|--------|-----------------|------------|-------|

   ## Ledger (append-only)

   - YYYY-MM-DD: #4 reclassified Complex -> Complicated (predictions held
     across 3 probes). Spec unblocked.
   ```

   On re-runs: update table rows in place, keep the ledger append-only, and lead
   the reply with what moved domains since last time, not with the full table.
   The drift is the news.

## Rules

- Never classify from the title alone if the body is available. Titles lie;
  reproduction steps don't.
- Mixed-domain items get split, not averaged.
- The map is a snapshot. Items drift (mostly toward Clear as knowledge grows).
  Re-map when the plan is re-cut, not daily.
- The ledger doubles as a calibration record. An item that keeps getting
  reclassified back and forth is a signal about the classifier, not the work:
  route it to Confusion and decompose it.
