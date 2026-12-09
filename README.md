# color-cheat-sheet

![Color Cheat Sheet: UI color rules + WCAG 2.2 checks](assets/social-preview/color-cheat-sheet-social-preview.png)

A Claude skill that gives Claude a color checklist for building and reviewing palettes, brand colors and interfaces. It combines practical design rules with the matching WCAG 2.2 contrast and accessibility checks.

Bahasa Indonesia: [README.id.md](README.id.md)

## What the skill does

Ask Claude to design or review colors and it works from these rules:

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

When reviewing a design, Claude reports pass, fail or not applicable per rule, gives the measured contrast ratio with the WCAG criterion it was checked against, and says so when a ratio can't be measured.

## Repo layout

```
color-cheat-sheet/
├── skills/
│   └── color-cheat-sheet/
│       └── SKILL.md              # the skill itself
├── docs/
│   ├── wcag-notes.md             # WCAG 2.2 criteria used, with W3C sources
│   └── thumbnail-prompt.md       # design brief for the GitHub social preview image
├── assets/
│   └── social-preview/
│       └── color-cheat-sheet-social-preview.png   # 1280 x 640 thumbnail
├── CHANGELOG.md
├── LICENSE
├── README.md
└── README.id.md
```

## Install

**Claude Code.** Copy the skill folder into your skills directory:

```bash
git clone https://github.com/yusabdul/color-cheat-sheet.git
cp -r color-cheat-sheet/skills/color-cheat-sheet ~/.claude/skills/
```

For one project only, copy it to `.claude/skills/` inside that project instead.

**Claude app (claude.ai).** Zip the `skills/color-cheat-sheet` folder so that `SKILL.md` is inside it, then upload the zip in the Skills settings. Whether you can add skills depends on your plan and your organization's settings.

## Use it

Examples of prompts that should trigger it:

- "Build a color palette for my SaaS dashboard. Brand blue is #0071E3."
- "Review the colors in this screen against the cheat sheet."
- "Does this button text pass contrast?"
- "Make a dark mode version of this palette."

## Naming

The skill is called `color-cheat-sheet`. The rules cover brand palettes as well as interfaces, so a narrower name such as `web-color-cheat-sheet` would undersell it. The description says it is for UI, brand and palette work, which is what Claude reads when deciding to use it.

## Accuracy notes

- WCAG 2.2 is the current W3C Recommendation. WCAG 3.0 is still a working draft whose requirements will change, so the skill does not use it or APCA for pass/fail decisions. Details in [docs/wcag-notes.md](docs/wcag-notes.md).
- Focus Appearance (2.4.13) is Level AAA in WCAG 2.2, per the W3C Understanding document. Some third-party summaries list it as AA.

## Social preview image

The thumbnail at the top of this README is `assets/social-preview/color-cheat-sheet-social-preview.png` (1280 × 640 px). Upload the same file under the repository's Settings, in the Social preview section, so it shows when the link is shared. The design brief it was made from is in [docs/thumbnail-prompt.md](docs/thumbnail-prompt.md).

## Author

Yusuf Abdul Qohhar ([@yusabdul](https://github.com/yusabdul))

## License

MIT. See [LICENSE](LICENSE).
