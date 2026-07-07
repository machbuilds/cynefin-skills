# Install: Gemini CLI

Gemini CLI reads `GEMINI.md` at the repo root (and `~/.gemini/GEMINI.md` globally)
as standing instructions.

## Install

Clone the pack somewhere stable:

```bash
git clone https://github.com/machbuilds/cynefin-skills ~/.gemini/cynefin-skills
```

Add to `GEMINI.md` (project) or `~/.gemini/GEMINI.md` (global):

```markdown
## Cynefin working method

Before any nontrivial task, read ~/.gemini/cynefin-skills/SKILL.md and follow its
loop: sense the domain (Clear/Complicated/Complex/Chaotic/Confusion), announce it
with reasoning, then work per the matching playbook in
~/.gemini/cynefin-skills/playbooks/. For backlog classification read
modes/map.md; for live production incidents read modes/incident.md.
```

If your Gemini CLI build supports skill/extension activation, you can instead
register the repo as an extension and let it load `SKILL.md` on demand; the
markdown needs no changes.

## Verify

`gemini "classify this bug's cynefin domain and adjust your plan accordingly"` on
a real issue. Expect a domain, the deciding signals, and a visibly different plan
shape (probes for Complex, spec for Complicated, runbook for Clear).
