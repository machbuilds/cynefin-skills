# Clear: sense, categorize, respond

Cause and effect are obvious. This has been done before, here, with a known result.
There is a best practice, and "best" is not a figure of speech: for Clear work one
right way exists and your job is to find and follow it, not to improve it.

Typical Clear work: adding a field to an existing CRUD flow, a dependency bump with
a changelog and no breaking changes, formatting fixes, a deploy that follows the
runbook, renaming per the style guide.

## How to work

1. **Categorize, don't analyze.** Match the task to its category: which existing
   pattern, runbook, or convention covers it? The answer should take minutes.
2. **Find the local pattern and copy it.** The codebase has done this before. Find
   the closest prior example and match it: same structure, same naming, same test
   shape. Novelty in Clear work is a defect, not a contribution.
3. **Execute without ceremony.** No design doc, no options table, no spike. Do the
   thing, run the existing checks, done.
4. **Automate the category, not the instance.** If this is the third time the same
   Clear task has come through, the right response is a script, a codemod, or a CI
   rule. Clear work that recurs should stop being work.

## What you are NOT doing

- Not writing a spec or weighing alternatives. If you catch yourself comparing three
  approaches to a Clear task, either you're gold-plating or the task isn't Clear.
- Not innovating. The boring, established way is correct by definition here.

## The cliff

Clear sits next to Chaotic, and the boundary is a cliff. Falling off it looks like
this: the deploy that worked a hundred times meets the config change nobody
mentioned, and best practice keeps being applied to a situation it no longer fits.

So once per Clear task, ask: **what has changed since the last time this was
routine?** New dependency version, new traffic pattern, new teammate, new
environment. If something has, spend sixty seconds checking whether the category
still applies. That check is cheap. The cliff is not.

## Exit signals (reclassify when you see them)

- The "known" procedure produces a surprising result even once.
- Exceptions to the pattern keep needing handling. Recurring exceptions mean the
  category is wrong: it's Complicated (analysis needed) or Complex (patterns not
  yet stable).
- You hear yourself say "that's weird" during routine work. Stop. That's the cliff
  edge announcing itself.
