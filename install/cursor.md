# Install: Cursor

Cursor loads project rules from `.cursor/rules/` (`.mdc` files with frontmatter)
and legacy `.cursorrules`.

## Rules install

```bash
git clone https://github.com/machbuilds/cynefin-skills /tmp/cynefin-skills
mkdir -p .cursor/rules
cp /tmp/cynefin-skills/SKILL.md .cursor/rules/cynefin.mdc
cp -r /tmp/cynefin-skills/playbooks .cursor/rules/cynefin-playbooks
cp -r /tmp/cynefin-skills/modes .cursor/rules/cynefin-modes
```

Then edit the top of `.cursor/rules/cynefin.mdc` and replace the skill frontmatter
with Cursor rule frontmatter:

```yaml
---
description: Sense the Cynefin domain (Clear/Complicated/Complex/Chaotic/Confusion) before any nontrivial task and switch working method to match.
alwaysApply: true
---
```

Note: the relative links in SKILL.md point at `playbooks/`; after the copy above
they resolve against the `cynefin-playbooks` folder name, so either keep the
original folder names or fix the links. Simplest is copying the whole repo into
`.cursor/rules/cynefin/` and letting the agent follow paths from there.

## Verify

Ask the agent in chat: "what cynefin domain is this task in, and what does that
change?" Expect a domain call plus a different method, not just the label.
