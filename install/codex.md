# Install: Codex CLI

Codex reads `AGENTS.md` at the repo root (and `~/.codex/AGENTS.md` globally). Two
options, depending on how much of the pack you want in context.

## Option 1: reference the pack (recommended)

Clone the pack somewhere stable:

```bash
git clone https://github.com/machbuilds/cynefin-skills ~/.codex/cynefin-skills
```

Add to `AGENTS.md` (project) or `~/.codex/AGENTS.md` (global):

```markdown
## Cynefin working method

Before any nontrivial task, read ~/.codex/cynefin-skills/SKILL.md and follow its
loop: sense the domain (Clear/Complicated/Complex/Chaotic/Confusion), announce it
with reasoning, then work per the matching playbook in
~/.codex/cynefin-skills/playbooks/. For backlog classification use modes/map.md;
for live production incidents use modes/incident.md.
```

## Option 2: inline the core

If you'd rather not depend on a cloned path, paste the full text of `SKILL.md`
into `AGENTS.md` under a `## Cynefin working method` heading, and paste the five
playbooks below it. Larger context cost, zero moving parts.

## Verify

`codex "what cynefin domain is this bug in, and how does that change your
approach?"` on a real issue. Expect a domain, signals, and a method switch, not
just a label. Keep the word "cynefin" in the ask; a bare "what domain" reads as
business domain.
