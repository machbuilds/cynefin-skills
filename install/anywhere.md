# Install: anywhere (any LLM, any agent)

The pack is plain markdown with zero dependencies, so it works in any tool that
accepts instructions: a system prompt, a custom GPT, a Claude project, an
Open WebUI preset, a raw API call.

## Minimal (one file)

Paste the full text of [`SKILL.md`](../SKILL.md) into your system prompt or
standing instructions. The sensing table, the loop, and the rules all live there;
the model will work from the summaries even without the playbook files.

## Full (the whole method)

Paste, in order:

1. `SKILL.md`
2. the five files in `playbooks/`
3. `modes/map.md` and `modes/incident.md` if you want the modes

Total is roughly 25 KB of text. If your context budget is tight, `SKILL.md` plus
`playbooks/complex.md` and `playbooks/chaotic.md` cover the two domains where the
method switch changes behavior the most.

## Prompted use (no install at all)

Even one-shot, this works:

> Before answering, classify my problem's Cynefin domain (Clear, Complicated,
> Complex, Chaotic, or Confusion) based on whether cause and effect are obvious,
> discoverable by analysis, visible only in hindsight, absent, or disputed. State
> the domain and your reasoning. Then use the matching method: best practice for
> Clear, analysis and tradeoffs for Complicated, safe-to-fail probes (no spec!)
> for Complex, stabilize-first for Chaotic, decompose-and-route for Confusion.
> Name what you are deliberately NOT doing and why.

## Verify

Give it the same task twice with different framing (once as a reproducible bug,
once as a flaky under-load mystery). If both get the same working method, the
routing isn't landing; include more of the playbooks.
