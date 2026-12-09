# Design brief: GitHub social preview for `color-cheat-sheet`

Hand this whole file to the AI designer, together with the reference image. Everything below is written to be followed literally. Where a value is marked "approx.", match it by eye and adjust optically.

---

## 1. Goal

Design the **GitHub social preview image** for a repository called `color-cheat-sheet`. This is the image that shows when the repo link is shared on X, LinkedIn, Slack, WhatsApp and similar apps.

It must do three things at a glance, including when it is shrunk to about 320 px wide:

1. Read the title: **Color Cheat Sheet**.
2. Suggest "bad color becomes good color" (a before/after).
3. Look clean, modern and light, like a polished tutorial thumbnail.

### What the repo is (for context only, do not write this on the image)

A skill for AI coding agents (Claude Code, Codex, Gemini Antigravity, Grok Build). It gives the agent a checklist of color rules for UI and brand work (palettes, color roles, contrast, accessibility) so it can build and review colors properly. The audience is designers and developers.

## 2. Deliverables

| File | Spec |
|---|---|
| `color-cheat-sheet-social-preview.png` | **1280 × 640 px**, 2:1, sRGB, PNG, under 1 MB (GitHub's limit for this image) |
| `color-cheat-sheet-social-preview@2x.png` | 2560 × 1280 px master, same design |
| Editable source | SVG, Figma, or the design tool's native file, with text left as live text and a font list |

Only the light version is needed. No dark variant.

## 3. The reference image

The attached reference is a blog thumbnail ("Replace Image in Canva"). **Use it for style and layout only.** Do not copy its wording, brand name, mountain-and-sun artwork or badge icon, and do not use any Canva branding. The artwork you draw must be original.

What to take from it:

- **Background:** very light off-white, flat, clean.
- **Title:** huge, heavy, rounded-geometric sans-serif, tight letter spacing, centered, stacked on two lines. Most of the title is near-black navy, with one phrase in a single accent color (teal in the reference).
- **Two flanking illustrations:** one on the far left, one on the far right, each a rounded square card with a thick white border and soft outline, sitting in front of a larger pale tinted rounded rectangle (lavender on the left, mint on the right). The cards are tilted a few degrees in opposite directions.
- **Left = before, right = after.** The left illustration is muted and grey-blue. The right one is saturated and colorful. A round white badge sits on the lower-right corner of the left card.
- **Sparkle marks:** three short slanted dashes with round ends near the top outer corner of each card. Grey on the left, teal on the right.
- **A curved arrow** under the title, in the accent color, sweeping left to right with a solid arrowhead.
- **Flat vector look:** no photos, no 3D, no heavy gradients, soft rounded corners everywhere.

## 4. Copy (exact text, nothing else on the canvas)

| Element | Text | Notes |
|---|---|---|
| Title line 1 | `Color` | Navy |
| Title line 2 | `Cheat Sheet` | Accent color |
| Subtitle (one line, under the arrow) | `UI color rules + WCAG 2.2 checks` | Optional but recommended. Secondary grey |

Spell it exactly. Title case on the title, sentence case on the subtitle. Do not add hex codes, a URL, a GitHub or Claude logo, a version number or a username.

## 5. Canvas and layout (1280 × 640 grid)

- **Safe area:** keep all text, arrows and card content inside a 64 px margin on every side. Platforms crop edges differently. Only the pale tinted backdrop shapes may bleed off the left and right edges.
- **Three columns:**
  - Left illustration group: centered at x ≈ 170, y ≈ 320.
  - Center text column: x ≈ 340 to 940.
  - Right illustration group: centered at x ≈ 1110, y ≈ 320.
- **Title block:** two lines, centered horizontally in the center column, optically centered slightly above the vertical middle. Line 1 baseline at y ≈ 255, line 2 baseline at y ≈ 355 (approx.).
- **Arrow:** under the title, y ≈ 405 to 470, spanning x ≈ 400 to 880. A gentle curve that dips about 40 px below the straight line between its ends, starting at the left and ending in an arrowhead pointing right.
- **Subtitle:** centered, baseline y ≈ 548 (approx.).
- Leave generous empty space. The reference works because it is not crowded.

## 6. Typography

- **Title font:** a heavy geometric sans-serif. First choice **Poppins ExtraBold (800)**. Acceptable alternatives: Montserrat ExtraBold, Outfit ExtraBold, Plus Jakarta Sans ExtraBold. Use one family throughout.
- **Title size:** about 92 to 100 px, so that "Cheat Sheet" is about 600 px wide and fits the center column without touching the illustrations.
- **Title spacing:** letter spacing about -1%, line height about 1.05.
- **Subtitle:** same family, Medium (500), about 30 px, no tracking change.
- Never shrink the title below 88 px to make room. If it doesn't fit, make the side illustrations smaller instead.

## 7. Color palette

The image follows the same 60-30-10 rule the skill teaches: mostly light background, some dark, a small amount of accent.

| Role | Hex | Share | Used for |
|---|---|---|---|
| Background | `#F8F9FC` | ~60% | Canvas |
| Ink (navy) | `#0B1026` | ~30% | Title line 1, key shapes in the right card |
| Accent (teal) | `#007C8F` | ~10% | Title line 2, arrow, right sparkles, right card button |
| Secondary text | `#5B6475` | small | Subtitle, body bars in the right card |
| Left backdrop tint | `#ECEBFA` | | Pale lavender shape behind the left card |
| Right backdrop tint | `#D5F2EE` | | Pale mint shape behind the right card |
| Card border | `#FFFFFF` | | 6 px white border on both cards |
| Card outline | `#D9DDE7` | | 1 px outline outside the white border |
| "Before" greys | `#E6E9F0` (card fill), `#C9CED9` (body bars), `#B8BECB` (heading bar), `#D5D9E3` (button), `#9AA1B2` (left sparkles) | | Left card only |

Do not introduce other hues. Use the accent teal as the only saturated color. Do not use pure black (`#000000`) anywhere.

### Contrast, measured (the design must meet these)

| Pair | Ratio | Requirement met |
|---|---|---|
| Navy `#0B1026` on background `#F8F9FC` | 17.87:1 | Title line 1 |
| Teal `#007C8F` on background `#F8F9FC` | 4.66:1 | Title line 2 and arrow (4.5:1 text, 3:1 graphics) |
| Subtitle `#5B6475` on background `#F8F9FC` | 5.66:1 | 4.5:1 for normal text |
| White on teal `#007C8F` | 4.91:1 | Button label bar in the right card |
| Navy on mint `#D5F2EE` | 15.91:1 | Right card content on its backdrop |

The left card is **supposed** to fail: its bars are about 1.5:1 against the card fill. That is the "before". Do not fix it.

## 8. Illustration spec

The two illustrations are the **same small interface card** shown twice, so the before/after reads instantly. Keep the same layout, sizes and positions in both. Only the colors change.

### Shared card construction

- Card size about 220 × 250 px, corner radius about 28 px.
- 6 px white border, then a 1 px `#D9DDE7` outline outside it.
- Inside the card, top to bottom, with 24 px padding:
  1. Heading bar: rounded rectangle, 60% of inner width, 16 px high.
  2. Two body bars: 100% and 75% of inner width, 10 px high, 12 px gap.
  3. A thumbnail block: rounded rectangle, full width, about 60 px high, sitting between the body bars and the button.
  4. A pill button at the bottom: about 110 × 34 px, fully rounded, with a short label bar inside it (about 60 × 8 px).
- **No real text inside the cards.** Use bars only.
- Behind each card, a larger pale tinted rounded rectangle (about 250 × 330 px, radius 36 px), offset slightly so the card overlaps it. The backdrops may bleed off the canvas edge.
- Tilt: left card and backdrop rotated about -5°, right card and backdrop about +5° (opposite directions).

### Left card: "before" (washed out)

- Card fill `#E6E9F0`.
- Heading bar `#B8BECB`, body bars `#C9CED9`, thumbnail block `#D5D9E3`, button fill `#D5D9E3` with label bar `#B8BECB`.
- Backdrop `#ECEBFA`.
- Three short slanted sparkle dashes at the top-left outer corner: stroke 4 px, round caps, `#9AA1B2`, lengths about 18 to 26 px.
- **Badge:** a white circle, about 64 px across, on the lower-right corner of the card, overlapping the edge, with a soft light-grey outline. Inside it, a simple **contrast symbol**: a circle outline in navy with its right half filled navy. Stroke about 4 px.

### Right card: "after" (clear hierarchy)

- Card fill `#FFFFFF`.
- Heading bar `#0B1026`, body bars `#5B6475`, thumbnail block in the mint tint `#D5F2EE` with a small teal `#007C8F` circle and a smaller triangle inside it (abstract, no mountain scene), button fill `#007C8F` with a white label bar.
- Backdrop `#D5F2EE`.
- Three short slanted sparkle dashes at the top-right outer corner, same sizes as the left, `#007C8F`.
- Small check badge on the lower-right corner of the card to echo the left badge: white circle about 64 px, teal check mark inside, stroke about 5 px, round joins.

### Shadows

Tinted, never black. Left card: `rgba(90, 80, 160, 0.12)`, blur 24 px, offset y 12 px. Right card: `rgba(0, 124, 143, 0.18)`, blur 24 px, offset y 12 px.

### Arrow

Accent teal `#007C8F`, stroke 8 px, round caps, one smooth curve with a solid triangular arrowhead about 28 px wide. It should visually connect "Color" on the left of the title to the right-hand card, meaning "left becomes right".

## 9. Style rules

- Flat vector. Crisp edges. No texture, noise, grain or pattern on the background.
- Soft rounded corners throughout, no sharp rectangles.
- No gradients, except an optional very faint linear fade inside the two backdrop tints.
- No outlines on the title text, no drop shadow on the title.
- Mood: calm, precise, friendly. Closer to a tutorial cover than to a marketing banner.

## 10. Do not

- Do not copy the reference's wording, artwork, badge or any Canva branding.
- Do not use any logo, mascot or brand mark, including GitHub's and Claude's.
- Do not use photographs, stock images, 3D, glassmorphism or neon.
- Do not add more than the three text elements listed in section 4.
- Do not use a color outside the palette in section 7.
- Do not place anything inside the 64 px safe margin except the backdrop shapes.
- Do not use pure black or black shadows.
- Do not make the "after" card busier than the "before" card. Same structure, only better color.

## 11. If the tool is an image generator (not a vector or design tool)

Image generators draw text unreliably. Use this two-step approach:

1. Generate the artwork **without any text**, leaving the center empty, using the short prompt below. Generate the left and right cards separately if the result is poor.
2. Place the title, subtitle and arrow in a design tool (Figma, Canva, Illustrator, Affinity) using the exact fonts, sizes and colors above.

### Short prompt (for step 1)

> Flat vector illustration, 2:1 wide banner, very light off-white background (#F8F9FC). Left side: a small rounded user-interface card with a thick white border, tilted slightly counter-clockwise, in front of a pale lavender rounded rectangle. The card is washed out and low contrast, all pale grey bars: a heading bar, two body bars, a thumbnail block and a pill button. A white round badge on its lower-right corner holds a half-filled circle symbol. Three short slanted grey sparkle dashes at its top-left corner. Right side: the exact same card layout, tilted slightly clockwise, in front of a pale mint rounded rectangle, but clear and high contrast: dark navy heading bar (#0B1026), grey-blue body bars, a mint thumbnail block with a small teal circle and triangle, a teal pill button (#007C8F) with a white label bar, a small white round check badge on its lower-right corner, and three short slanted teal sparkle dashes at its top-right corner. Tinted soft shadows, no black shadows. Large empty space in the center. Soft rounded corners, minimal, clean, tutorial-thumbnail style. No text, no logos, no photos, no 3D.

## 12. Quality checklist (check before delivering)

- [ ] Title reads clearly when the image is viewed at 320 px wide.
- [ ] Greyscale test: convert to greyscale. The title is still the strongest element, and the left and right cards still look different.
- [ ] Title and subtitle spelled exactly as in section 4.
- [ ] All text and arrow content is inside the 64 px safe margin.
- [ ] Contrast values in section 7 still hold on the final export.
- [ ] Left and right cards have identical structure, size and position (only color and tilt differ).
- [ ] No logo, no Canva element, no color outside the palette.
- [ ] PNG is 1280 × 640 and under 1 MB.
- [ ] The editable source and font names are included.
