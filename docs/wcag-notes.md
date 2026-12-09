# WCAG notes

Checked on 2026-12-09. Re-check the W3C pages before relying on these when standards change.

## Which version

- **WCAG 2.2** is the current W3C Recommendation and the version this skill uses.
- **WCAG 3.0** is a working draft. W3C says the final requirements will differ from the draft, and that WCAG 3 will not supersede WCAG 2, which will not be deprecated for several years after WCAG 3 is finalized. The most recent draft update W3C lists is September 2026.
- APCA appears in discussions of WCAG 3 contrast but is not a WCAG 2.2 requirement, so the skill does not use it for pass/fail.

## Criteria used by the skill

| Criterion | Level | What the skill uses |
|---|---|---|
| 1.4.3 Contrast (Minimum) | AA | 4.5:1 for normal text. 3:1 for large text: at least 18pt (24px) or at least 14pt bold (about 18.5px). The threshold is not rounded, so 4.499:1 fails. Applies to placeholder text and hover/focus text. Logos are exempt, brand guidelines are not an exemption |
| 1.4.6 Contrast (Enhanced) | AAA | 7:1 for normal text, 4.5:1 for large text |
| 1.4.11 Non-text Contrast | AA | 3:1 against adjacent colors for UI components and meaningful graphics. Inactive components are exempt |
| 1.4.1 Use of Color | A | Color must not be the only way to convey information |
| 2.4.7 Focus Visible | AA | A keyboard focus indicator must be visible |
| 2.4.13 Focus Appearance | AAA | The focus indicator needs enough size and contrast. Level AAA per the W3C Understanding document; some third-party summaries list it as AA |

## Common design advice and the criterion behind it

| Advice | WCAG |
|---|---|
| Aim for at least 4.5:1 on body text | 1.4.3 |
| A red border alone is easy to miss, so add an icon and a message | 1.4.1 |
| Design every state, including focused | 2.4.7, 2.4.13, 1.4.11 |
| Check contrast on anything people read | 1.4.3 (and 1.4.11 for non-text) |

## Sources

- Understanding SC 1.4.3 Contrast (Minimum): https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html
- Understanding SC 1.4.11 Non-text Contrast: https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast
- Understanding SC 1.4.6 Contrast (Enhanced): https://www.w3.org/WAI/WCAG21/Understanding/contrast-enhanced
- Understanding SC 2.4.13 Focus Appearance: https://www.w3.org/WAI/WCAG22/Understanding/focus-appearance
- WCAG 3 Introduction: https://www.w3.org/WAI/WCAG3
