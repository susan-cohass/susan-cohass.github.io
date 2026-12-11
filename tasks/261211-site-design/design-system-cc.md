# Design system (cc) v1, 2026-12-11

## Subject
Social-science undergraduates learn to build small networks of AI agents that
solve real, bottom-up problems in Singapore and the region. The site is their
home base during the course and after it. Susanna is the site's friendly
guide (the logo shows a plumeria flower, a batik collar, a navy top and a
sky-blue disc).

## Concept: "the network"
The course's core idea (a problem connected to agents that each have a role)
is the one visual device. It appears in exactly two places:
1. Home hero: an inline SVG node-link diagram. One "problem" node is linked to
   four role nodes (collector, analyst, writer, verifier) and a human
   checkpoint. It draws in once on load and stays still if reduced motion is set.
2. Section index (Home) and page sub-navigation: a vertical "path" in which
   each section is a node on a thin line. This replaces a grid of identical
   cards.
Everything else stays quiet.

## Colour (taken from the Susanna logo; not cream, not terracotta)
| Token | Hex | Use |
|---|---|---|
| --ink | #1C2747 | text, header, footer (navy from her top) |
| --sky | #A8DCE3 | the hero disc, node fills, hover tint |
| --sky-wash | #EEF7F9 | alternating page bands, table stripes |
| --plumeria | #F2C94C | the one highlight: the active node, focus ring, "coming soon" badge |
| --batik | #7A4E2D | links on white (contrast 7.6:1), small rules |
| --paper | #FFFFFF | background |
Body text is --ink on --paper (contrast ≥ 12:1). Never put --plumeria text on white.

## Type
- System humanist sans stack, with no web-font request yet:
  `"Avenir Next", Avenir, "Segoe UI", "Helvetica Neue", system-ui, sans-serif`.
  Proposed later, with approval: self-hosted Atkinson Hyperlegible.
- Scale (1.25 ratio): 14 / 16 (body; 18 on screens ≥ 900 px) / 20 / 25 / 31 / 39 / 49 px (h1).
- Weights: 400 body, 600 headings, 700 only for the hero line. Sentence case
  everywhere. No all-caps eyebrow labels, no monospace labels, no "→" in
  link text.
- Measure ≤ 70ch; body line-height 1.6; headings 1.2.

## Layout
- Container 1120 px; text column 70ch; left-aligned throughout.
- Header: small logo, site name "SUSAN · Social Understanding & Solutions",
  and a 6-item nav (Home, Teaching, Materials, Grant & Publication, Community,
  About). Below 760 px the nav becomes a disclosure menu (a `<details>`
  element, works without JS).
- Home:
```
[header ─────────────────────────────────────── nav]
| Hero line (h1, 2 lines)       |   network SVG     |
| 2-sentence intro              |   (problem→roles) |
| [Explore the course]          |                   |
|──── section path ─────────────────────────────────|
 ●  Teaching           blurb
 │
 ●  Materials          blurb
 │
 ●  Grant & Publication blurb
 │
 ●  Community          blurb
 │
 ●  About              blurb
[footer: licence · repo · last updated]
                                  (Susanna ◉) ← fixed bottom-right
```
- Inner pages: h1 plus a lead paragraph, then content. Teaching uses a
  13-row schedule table, with week 13 highlighted in --plumeria as the Roadshow.
- Community: project grid (the only card grid; one radius of 10 px, a 1 px
  border and no shadows). The project page ends with a consent block: a
  --sky-wash panel with a batik left rule, titled "Shared with the authors' consent".

## Susanna placeholder (no chat, no API)
- Fixed 64 px round logo, bottom-right, on every page (Home is required). The
  small plumeria badge reads "Soon".
- Activating it (a button with aria-expanded) opens a small popover with this
  text: "I'm Susanna, the course assistant. I'm not online yet. Soon I'll answer
  your questions here." Esc or a click outside closes it. No network requests.
- Community page: an inline note using the same text and the avatar.

## Quality floor
WCAG 2.2 AA; visible focus (a 3 px --plumeria outline with an --ink offset);
works at 360 px; `prefers-reduced-motion` honoured; images have alt text;
the logo is resized to 128 px and 256 px WebP/JPEG for the web (the 960 px
original is not served).
