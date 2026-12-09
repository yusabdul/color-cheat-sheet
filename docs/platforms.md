# Supported agents

The skill is one `SKILL.md` file in the open Agent Skills format. The two required frontmatter fields are `name` and `description`, the folder name must match `name`, and the name is lowercase letters, digits and hyphens, up to 64 characters. Claude Code, Codex, Gemini Antigravity and Grok Build all load skills in this format, so the same folder works in each.

Folder locations checked on 2026-12-09. Agents change these between releases, so check the agent's own docs if the skill doesn't show up.

| Agent | Project folder | User folder | Run it by name |
|---|---|---|---|
| Claude Code | `.claude/skills/` | `~/.claude/skills/` | `/color-cheat-sheet` |
| Codex | `.agents/skills/` (scanned from the working directory up to the repo root) | `~/.codex/skills/` | `$color-cheat-sheet` or `/skills` |
| Gemini Antigravity | `.agents/skills/` (`.agent/skills/` still works) | `~/.gemini/config/skills/` | `/color-cheat-sheet` |
| Grok Build, terminal app (`grok`) | `.grok/skills/`, `.agents/skills/`, `.claude/skills/` | `~/.grok/skills/`, `~/.agents/skills/` | `/color-cheat-sheet` |
| Grok Build, desktop app (formerly Cursor) | `.agents/skills/`, `.cursor/skills/`, also `.claude/skills/` and `.codex/skills/` | `~/.agents/skills/`, `~/.cursor/skills/` | `/color-cheat-sheet` |

All agents also pick the skill up on their own when a task matches its description.

## Which folder to use

- **One folder for everything except Claude Code:** `.agents/skills/` in the project is read by Codex, Antigravity and both Grok Build apps. Add `.claude/skills/` for Claude Code, or use `scripts/install.sh all --project <dir>`, which does both.
- **User-level installs** go in a different folder per agent, so `scripts/install.sh all` writes to each.

## Notes on conflicting information

- **Codex user folder.** OpenAI's skill-authoring page names `~/.codex/skills`. Some third-party guides list `~/.agents/skills`. The install script uses `~/.codex/skills`.
- **Antigravity user folder.** The current Antigravity docs list `~/.gemini/config/skills/`. An older Google codelab lists `~/.gemini/antigravity/skills/`. The install script uses the current docs. Antigravity's project default is `.agents/skills`, with `.agent/skills` kept for backward compatibility.
- **Grok Build naming.** Cursor was renamed Grok Build on 2026-11-30. The desktop app is the former Cursor app. The terminal app was already called Grok Build, and it now runs Cursor's agent harness. The Cursor docs still use the `.cursor/` folder name for now.

## Agents without skill support

Copy the body of `skills/color-cheat-sheet/SKILL.md` (everything below the frontmatter) into the agent's standing instructions file instead, such as `AGENTS.md`, a Cursor rule file, or a custom instructions field. The rules work the same, but the agent loads them every session instead of only when a color task comes up.

## Sources

- Agent Skills specification: https://agentskills.io/specification
- Codex skills: https://developers.openai.com/codex/skills
- Codex skill authoring: https://developers.openai.com/codex/skills/create-skill
- Antigravity skills: https://antigravity.google/docs/skills
- Cursor / Grok Build skills: https://cursor.com/docs/skills
- Grok Build skills paths: https://deepwiki.com/xai-org/grok-build/4.2-skills-and-plugins
- Cursor renamed to Grok Build: https://thenewstack.io/spacex-cursor-grok-build/
