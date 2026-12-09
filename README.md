# color-cheat-sheet

![Color Cheat Sheet: UI color rules + WCAG 2.2 checks](assets/social-preview/color-cheat-sheet-social-preview.png)

An agent skill for building and reviewing colors in interfaces, brands and palettes. It follows ten rules, from the 60-30-10 palette split to WCAG 2.2 contrast ratios, and reports each design as pass, fail or not applicable.

It works with **Claude Code, Codex, Gemini Antigravity and Grok Build** (the terminal app and the desktop app, formerly Cursor). All four load the same `SKILL.md` format.

Bahasa Indonesia: [README.id.md](README.id.md)

## The ten rules

1. One brand color, plenty of neutrals.
2. 60% dominant, 30% secondary, 10% accent.
3. Build a scale instead of inventing new shades.
4. Name colors by their role, not their appearance.
5. One color for everything clickable.
6. Text contrast of at least 4.5:1 (3:1 for large text).
7. 3:1 for buttons, inputs, icons and chart marks.
8. Visible keyboard focus.
9. Never rely on color alone.
10. Judge colors in place, not as swatches.

## What the agent does with them

- **Building a palette:** starts from one brand color and the neutrals, applies the 60-30-10 split, generates a 10-step scale, tints the greys toward the brand hue, names every color by role, then tests the text and control pairs against the WCAG table.
- **Reviewing a design:** goes through the rules in order and marks each as pass, fail or not applicable, naming the element and the fix. Contrast results include the measured ratio and the criterion, for example "4.1:1, fails 1.4.3". If a ratio can't be measured from what it has, it says so.

## Install

```bash
git clone https://github.com/yusabdul/color-cheat-sheet.git
cd color-cheat-sheet

./scripts/install.sh all                      # user-level, all four agents
./scripts/install.sh codex                    # one agent: claude | codex | antigravity | grok
./scripts/install.sh all --project ~/my-app   # one project instead of your user folder
```

Restart the agent afterwards. On Windows, or if you prefer to copy by hand, put the `skills/color-cheat-sheet` folder in the matching folder below.

| Agent | Project folder | User folder |
|---|---|---|
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.codex/skills/` |
| Gemini Antigravity | `.agents/skills/` | `~/.gemini/config/skills/` |
| Grok Build | `.agents/skills/` | `~/.grok/skills/` or `~/.agents/skills/` |

`.agents/skills/` in a project is read by Codex, Antigravity and Grok Build, so one copy covers all three. Claude Code needs `.claude/skills/`. Full details, sources and known differences between docs are in [docs/platforms.md](docs/platforms.md).

For the Claude app on the web, zip the `skills/color-cheat-sheet` folder so `SKILL.md` sits inside it and upload it in the Skills settings. Whether you can add skills depends on your plan and your organization's settings.

## Use it

The agent loads the skill on its own when a task is about colors. You can also run it by name: `/color-cheat-sheet` in Claude Code, Antigravity and Grok Build, or `$color-cheat-sheet` in Codex.

Example prompts:

- "Build a color palette for my SaaS dashboard. Brand blue is #0071E3."
- "Review the colors in this screen against the cheat sheet."
- "Does this button text pass contrast?"
- "Make a dark mode version of this palette."

## Naming

The skill is called `color-cheat-sheet`. The rules cover brand palettes as well as interfaces, so a narrower name such as `web-color-cheat-sheet` would undersell it. The description names UI, brand and palette work, and that is what each agent reads when it decides whether to load the skill.

## Accuracy notes

- WCAG 2.2 is the current W3C Recommendation. WCAG 3.0 is still a working draft whose requirements will change, so the skill does not use it or APCA for pass/fail decisions. Details are in [docs/wcag-notes.md](docs/wcag-notes.md).
- Focus Appearance (2.4.13) is Level AAA in WCAG 2.2, per the W3C Understanding document. Some third-party summaries list it as AA.

## Repo layout

```
color-cheat-sheet/
├── skills/
│   └── color-cheat-sheet/
│       └── SKILL.md              # the skill itself
├── scripts/
│   └── install.sh                # installs the skill for each agent
├── docs/
│   ├── platforms.md              # folders, invocation and sources per agent
│   ├── wcag-notes.md             # WCAG 2.2 criteria used, with W3C sources
│   └── thumbnail-prompt.md       # design brief for the thumbnail
├── assets/
│   └── social-preview/
│       └── color-cheat-sheet-social-preview.png   # 1280 x 640 thumbnail
├── CHANGELOG.md
├── LICENSE
├── README.md
└── README.id.md
```

## Author

Yusuf Abdul Qohhar ([@yusabdul](https://github.com/yusabdul))

## License

MIT. See [LICENSE](LICENSE).
