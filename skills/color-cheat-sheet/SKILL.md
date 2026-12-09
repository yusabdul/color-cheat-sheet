---
name: color-cheat-sheet
description: Use when choosing, building, or reviewing colors for a UI, brand, or palette. Covers palette structure, color roles, interactive states, dark mode, contrast ratios, and WCAG 2.2 color checks.
---

# Color Cheat Sheet

Practical color rules for designers, plus the WCAG 2.2 color requirements that apply to them. Use it to build a palette, to design colors in an interface, or to review an existing design.

## Quick checklist

1. One brand color, plenty of neutrals.
2. 60% dominant, 30% secondary, 10% accent.
3. Build a scale instead of inventing new shades.
4. Name colors by their role, not their appearance.
5. One color for everything clickable.
6. Text contrast: at least 4.5:1 (3:1 for large text).
7. Buttons, inputs, icons and chart marks: at least 3:1 against what's next to them.
8. Keyboard focus is always visible.
9. Never rely on color alone.
10. Judge colors in place, not as swatches.

## 01. Basics

- **Mute most colors.** Bright colors work in a small swatch but tire people out across a full screen. Keep the palette mostly muted and save bright colors for places that need attention, such as the main button.
- **Do the greyscale test.** Turn the design black and white. If you can no longer tell what matters, and everything blends into one grey, the design leans too much on color and not enough on contrast.

## 02. Building a palette

Every color needs a reason to be there.

- **One brand color, lots of neutrals.** Pick one color people will link to the brand. Build the rest from whites, greys and near-blacks. Well-designed interfaces use very little color.
- **60-30-10.** About 60% dominant color (usually a neutral), 30% secondary, 10% accent. Start here when a design feels too flat or too busy.
- **Build a scale.** Make 10 steps of the main color, from very light to very dark, named 50, 100, 200 up to 900. When you need a lighter background or a darker hover color, pick a step instead of making up a new color.
- **Tip for making a scale:** stack two frames. Bottom one black, top one your main color. Lower the top frame's opacity in 20% steps (80%, 60%, 40% and so on), then use the color picker to read off consistent shades.

## 03. Color in interfaces

- **Name colors by their job.** Use `text-secondary` or `error`, not `grey-500` or `red`. This makes dark mode, rebrands and developer handoff easier. Keep red for errors and green for success, and don't use them as decoration.
- **One color for clickable things.** If blue means clickable, don't use that blue for decorative headings or random icons.
- **Design every state.** Buttons and inputs need default, hover, pressed, focused and disabled. Usually this is your color one step lighter or darker on the scale.
- **Don't just flip colors for dark mode.** Use dark greys instead of pure black, slightly lighter surfaces to show depth, and less saturated versions of your brightest colors. Contrast rules in section 04 apply in dark mode too.

## 04. Contrast and accessibility (WCAG 2.2)

WCAG 2.2 is the current W3C Recommendation. WCAG 3.0 is still a working draft, its final requirements will differ, and W3C says it will not supersede WCAG 2. Use the 2.2 numbers below. Do not apply WCAG 3.0 or APCA values as pass/fail rules.

The rules "check your contrast" and "don't rely on color alone" map to these success criteria:

| Check | WCAG 2.2 criterion | Level | Requirement |
|---|---|---|---|
| Body and other normal text | 1.4.3 Contrast (Minimum) | AA | 4.5:1 against its background. Not rounded: 4.499:1 fails |
| Large text | 1.4.3 Contrast (Minimum) | AA | 3:1. Large means at least 18pt (24px), or at least 14pt bold (about 18.5px) |
| Enhanced text contrast | 1.4.6 Contrast (Enhanced) | AAA | 7:1 for normal text, 4.5:1 for large text |
| Input borders, icons, chart lines and bars, other meaningful graphics | 1.4.11 Non-text Contrast | AA | 3:1 against adjacent colors |
| Color as the only signal | 1.4.1 Use of Color | A | Never the only way to show information. Add an icon, text, pattern or label |
| Keyboard focus | 2.4.7 Focus Visible | AA | A visible focus indicator must exist |
| Focus indicator strength | 2.4.13 Focus Appearance | AAA | The indicator itself needs enough size and a 3:1 contrast change |

How to apply them:

- **Check contrast.** Light grey text on white can look clean in Figma and be unreadable outdoors. Measure with a contrast-checking plugin or tool, don't eyeball it.
- **Text is covered even in odd places.** The 4.5:1 rule also applies to placeholder text and to text shown on hover or focus. Brand guidelines are not an exemption. Logos and logotypes are exempt, and so are inactive (disabled) controls.
- **Controls need contrast too.** If a field or button is only recognizable by its border or fill, that border or fill needs 3:1 against the background. If the label text already makes the control clear, the border doesn't need to meet 3:1.
- **Each state counts.** Check default, hover, pressed and focused against their backgrounds, not only the default look. Disabled controls are exempt.
- **Don't rely on color alone.** A red border is not enough to show an error. Some people won't notice it or can't tell the color apart. Add an icon or a short message. In charts, label the data instead of expecting people to read it from color.
- **Dark mode and tinted surfaces.** Re-check every pair after switching theme. A pair that passes on white can fail on a dark grey surface.

## 05. Fine details

- **Some colors look lighter than they are.** Yellow and blue at the same lightness value look different: yellow seems brighter, blue darker. When building a scale, trust your eyes over the numbers. Then confirm with a contrast tool, because WCAG ratios are measured, not judged by eye.
- **Tint your greys.** Pure grey can look out of place next to a strong brand color. Add a little of the brand hue to the neutrals: warm greys with warm brand colors, cooler greys with cooler palettes. Re-check contrast after tinting.
- **Judge colors in place.** A grey square looks lighter on black than on white, and orange looks different next to blue than next to yellow. Check each color next to the other colors in the real design, never as a lone swatch.
- **Tint your shadows.** Real shadows pick up the color around them. A little blue in a shadow on a blue background looks more natural than plain black at 25% opacity.

## How to apply this skill

**When building a palette or scale:** start with one brand color and the neutrals, assign the 60-30-10 split, generate the 10-step scale, tint the greys toward the brand hue, name the colors by role, then test the text and control pairs you will actually use against the WCAG table in section 04.

**When reviewing a design:** go through the checklist in order and report each rule as pass, fail, or not applicable, with the specific element that fails and a concrete fix. For contrast, give the measured ratio and the criterion it was checked against (for example, "4.1:1, fails 1.4.3"). If a ratio can't be measured from what's available, say so instead of guessing.

**Keep it accurate:** state only the rules in this skill. WCAG requirements change between versions, so if a question needs a criterion not listed here, or the user asks about WCAG 3.0 or APCA, check the current W3C pages before answering and say which version the answer is based on.
