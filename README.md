<div align="center">
<pre>
 ██████╗██╗   ██╗███╗   ██╗███████╗███████╗██╗███╗   ██╗
██╔════╝╚██╗ ██╔╝████╗  ██║██╔════╝██╔════╝██║████╗  ██║
██║      ╚████╔╝ ██╔██╗ ██║█████╗  █████╗  ██║██╔██╗ ██║
██║       ╚██╔╝  ██║╚██╗██║██╔══╝  ██╔══╝  ██║██║╚██╗██║
╚██████╗   ██║   ██║ ╚████║███████╗██║     ██║██║ ╚████║
 ╚═════╝   ╚═╝   ╚═╝  ╚═══╝╚══════╝╚═╝     ╚═╝╚═╝  ╚═══╝
                    s k i l l s
</pre>
</div>

### Stop treating every problem the same.

**The Cynefin framework as agent skills: your coding agent senses whether a task is Clear, Complicated, Complex, or Chaotic, and changes how it works.**

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Dependencies](https://img.shields.io/badge/deps-none%2C%20pure%20markdown-green)
![Status](https://img.shields.io/badge/status-v1-brightgreen)
![Agents](https://img.shields.io/badge/works%20with-Claude%20Code%20%C2%B7%20Codex%20%C2%B7%20Cursor%20%C2%B7%20Gemini%20%C2%B7%20any%20LLM-orange)

*Unofficial. Cynefin® is a registered trademark of Cognitive Edge Pte Ltd. Framework by Dave Snowden (IBM, 1999). See [ATTRIBUTION.md](ATTRIBUTION.md).*

![The method switch: the same ticket routed as Complicated (analysis, same-day fix) vs Complex (safe-to-fail probes, no spec)](demos/method-switch.gif)

---

You know the failure mode. The agent writes a confident three-page spec for a
feature whose outcome depends on how users react (nobody can spec that). It
"investigates root causes" while production burns (stabilize first, diagnose
later). It weighs three architectural options for a rename (just do it). One
working style, applied to everything, wrong for most of it.

The Cynefin framework has been routing humans around this since 1999: figure out
what kind of situation you're in, then use that kind's method. This pack makes
your agent do it: sense the domain, announce it with reasoning, then **visibly
switch how it works**, and tell you what it's deliberately not doing.

## Quickstart

Claude Code, as a plugin (gets updates via `/plugin update`):

```
/plugin marketplace add machbuilds/cynefin-skills
/plugin install cynefin@cynefin-skills
```

Or as a plain skill, which is all the plugin wraps:

```bash
git clone https://github.com/machbuilds/cynefin-skills ~/.claude/skills/cynefin
```

For Codex, Cursor, Gemini CLI, or a raw system prompt, see [install/](install/):
the pack is plain markdown, so "install" means "put it where your agent reads
instructions."

The plugin also ships an auto-trigger hook: incident-shaped prompts ("prod is
down") load incident mode immediately, and the first nontrivial-shaped prompt of
a session gets a sensing nudge. Routing fires even when nobody remembers the
skill exists, which is exactly when it matters. The plain-skill clone relies on
self-triggering; in headless runs or with small models, say the word ("use the
cynefin skill on this" or "what cynefin domain is this in?") to force the
routing. First thing you should see:

> **Domain: Complex.** This bug only appears in production under load and
> observation changes it, so cause and effect are only visible in hindsight.
> **What I'm NOT doing:** writing a root-cause analysis today; it would be
> fiction. Here are three safe-to-fail probes instead, cheapest first.

## Three ways to drive it

1. **Triage lens** (the default): any nontrivial task gets sensed and routed.
   Clear gets the established pattern, no ceremony. Complicated gets analysis,
   tradeoffs, and a spec. Complex gets probes, no spec. Chaotic gets
   stabilization before diagnosis.
2. **Map mode**: "cynefin map this backlog." Every item classified, output as a
   table, plus the schedule it implies: batch the Clear, spec the Complicated,
   probe the Complex, decompose the unroutable. The map persists as
   `cynefin-map.md` in your repo if you say yes: a committed, PR-reviewable
   domain map with an append-only reclassification ledger, read back by the
   skill in every later session. See
   [a worked backlog](examples/map-a-backlog.md).
3. **Incident mode**: enters automatically when sensing returns Chaotic. Enforces
   act-sense-respond: one stabilizing action at a time, diagnosis explicitly
   deferred, no mid-incident scope creep, and a walk back out through Complex and
   Complicated when the fire is dead. See [the transcript](examples/incident.md).

## How it works

<div align="center">
<img src="assets/cynefin-framework-2022.jpg" alt="The Cynefin framework: five domains (Clear, Complicated, Complex, Chaotic, and the central Confusion/Disorder) laid out by the relationship between cause and effect." width="600">
<br>
<sub>The Cynefin framework, 2022. By Tom Cox, <a href="https://commons.wikimedia.org/wiki/File:Cynefin_framework_2022.jpg">via Wikimedia Commons</a>, licensed <a href="https://creativecommons.org/licenses/by-sa/4.0/">CC BY-SA 4.0</a> (unmodified). See <a href="ATTRIBUTION.md">ATTRIBUTION.md</a>.</sub>
</div>

One sensing question routes everything: **what's the relationship between cause
and effect here?**

```
                     ┌─────────────────────────────┐
        task ──────▶ │ sense: cause and effect are… │
                     └─────────────┬───────────────┘
                                   │
     obvious ──────▶ Clear        │ find the pattern, follow it
     discoverable ─▶ Complicated  │ analyze, compare, spec, build
     hindsight-only▶ Complex      │ safe-to-fail probes, no spec
     absent ───────▶ Chaotic      │ stabilize first, diagnose later
     disputed ─────▶ Confusion    │ decompose, route the parts
```

The agent announces the domain and its reasoning before working, names what the
method rules out, and watches two boundaries while it works: the **cliff**
(complacent "routine" work collapsing into chaos) and **drift** (Complex work
quietly becoming Complicated as patterns stabilize, which means it's time to
stop probing and start speccing).

The differentiation test lives in
[examples/triage-a-bug.md](examples/triage-a-bug.md): the same ticket text gets
two entirely different working methods depending on one sensing answer. If your
agent only produces labels ("this is Complex!") and then works the same way it
always does, the pack isn't loaded.

## What's in the box

| Path | What it is |
|---|---|
| [SKILL.md](SKILL.md) | The core loop: sense, announce, switch, watch boundaries |
| [playbooks/](playbooks/) | Five domain playbooks: how to work, what NOT to do, failure modes, exit signals |
| [modes/map.md](modes/map.md) | Backlog X-ray: classify everything, schedule by domain |
| [modes/incident.md](modes/incident.md) | Chaotic-domain commander with entry/exit criteria |
| [install/](install/) | Recipes: Claude Code, Codex, Cursor, Gemini, anywhere |
| [examples/](examples/) | Worked transcripts: bug triage fork, backlog map, incident |
| [hooks/](hooks/) + [scripts/](scripts/) | Claude Code plugin auto-trigger (one POSIX shell script, plugin installs only) |

The pack itself is pure markdown: no runtime, no dependencies, nothing to build,
~25 KB of prose an LLM executes. The one exception is the plugin's auto-trigger
hook, a single shell script that only exists on the Claude Code plugin path.

## FAQ

**Is this affiliated with The Cynefin Company?**
No. Unofficial, independent, not endorsed. The framework is Dave Snowden's; the
translation into agent behavior is ours. [ATTRIBUTION.md](ATTRIBUTION.md) has
sources and the trademark notice.

**Why not just tell my agent "use the Cynefin framework"?**
Models know the theory; they don't apply it under pressure. The pack turns theory
into enforced behavior: announcement before work, per-domain anti-patterns
("no spec in Complex"), refusal scripts for incident mode, exit signals for
reclassification. The worked examples exist because "knows about probes" and
"actually proposes three flagged probes instead of a spec" are different things.

**Does it work outside coding?**
The playbooks are written for engineering work (bugs, backlogs, incidents), but
the loop is domain-general. Point it at a decision memo and it will still route.

**What about Disorder? Some Cynefin material calls the fifth domain that.**
Same domain, current naming. Snowden's community now calls it Confusion; older
material says Disorder. The playbook covers the move either way: decompose and
route.

## Status

v1.1. The five playbooks, two modes, five install targets, three worked examples,
the plugin auto-trigger hook, and the persistent `cynefin-map.md` (which covers
domain-movement tracking in its lightest form: the ledger). Planned next, gated
on real usage signal: full calibration memory (classifications scored against
outcomes), team sensemaking (independent classification with disagreement
surfacing), CI and pager integrations.

## License

[MIT](LICENSE). The license covers this repository's text; it grants no rights to
the Cynefin® trademark.
