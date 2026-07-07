# Install: Claude Code

Two options: the plugin (managed, updatable) or a plain skill clone (simplest).
Same markdown either way.

## Plugin install (recommended)

```
/plugin marketplace add machbuilds/cynefin-skills
/plugin install cynefin@cynefin-skills
```

Update later with `/plugin update`. The repo carries its own single-plugin
marketplace (`.claude-plugin/marketplace.json`), so no third-party marketplace
is involved.

## Skill install

Skills live in `~/.claude/skills/` (personal, all projects) or `.claude/skills/`
(this project only). Claude Code discovers `SKILL.md` frontmatter automatically.

### Personal install (all projects)

```bash
git clone https://github.com/machbuilds/cynefin-skills ~/.claude/skills/cynefin
```

### Project install

```bash
git clone https://github.com/machbuilds/cynefin-skills .claude/skills/cynefin
```

Or add it as a submodule if the project tracks skills in git:

```bash
git submodule add https://github.com/machbuilds/cynefin-skills .claude/skills/cynefin
```

## Use

The skill self-triggers on nontrivial tasks via its description. To invoke
explicitly:

- "use the cynefin skill on this" or `/cynefin` style invocation
- "cynefin map this backlog" for map mode
- "prod is down, incident mode" for incident mode

## Verify

Ask Claude: "what cynefin domain is this in?" on any bug or ticket. You should
get a domain, the deciding signals, and a visibly different working method, not
just a label. Include the word "cynefin" in the ask: without it, small models
and headless (`claude -p`) runs answer generically instead of routing to the
skill (verified 2026-07-07). If even the explicit ask gets a generic answer,
the skill didn't load; check the path.
