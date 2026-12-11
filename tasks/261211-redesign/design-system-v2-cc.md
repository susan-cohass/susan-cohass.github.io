# Design system v2 (cc), 2026-12-11. Supersedes v1.

User verdict on v1: "not modern at all". Goal: a modern, fashionable, distinctly
Singaporean course brand. Method: frontend-design skill (plan, then check against defaults, then build).

## Subject, audience, job
SUSAN is a course in which social-science students build networks of AI agents
for real problems in Singapore and the region. The audience is undergraduates,
postgraduates and alumni, aged about 19 to 30, mostly on phones. The site's job
is to make the course feel like a place worth belonging to, and then help
students find what they need.

## Signature (spend the boldness here only)
1. **Living network hero.** A full-bleed deep-indigo band. On the right, an SVG
   network of 7 nodes (problem, collector, analyst, writer, verifier, human
   check, Susanna). On load the edges draw in once (stroke-dashoffset, 1.2 s),
   then a single plumeria pulse travels problem → verifier → human check. That is the
   only autonomous motion on the site; it is off under prefers-reduced-motion.
2. **Batik line pattern.** A tiling SVG motif adapted from the batik collar on
   Susanna's shirt: diamonds with four-petal plumeria centres, drawn as 1 px lines.
   It is used only at 8% opacity over the hero, and as the footer band.
   It gives a local identity no template has.

Everything else is quiet: lots of white space, crisp type, flat surfaces with no shadows.

## Colour
| Token | Hex | Role |
|---|---|---|
| --indigo | #161D45 | hero, footer, primary text on light |
| --indigo-2 | #252E66 | raised surfaces on dark, tab track |
| --lagoon | #3FB8C6 | interactive accents on dark; links on dark |
| --mist | #EAF6F8 | light panels, the active tab background |
| --plumeria | #FFC94A | one highlight: active nav, focus ring, Roadshow, "Soon" |
| --paper | #FBFCFE | page background (cool white, not cream) |
| --link | #0E6F7C | links on light (teal-dark, 5.9:1 on paper) |
Text on dark is #FFFFFF / rgba(255,255,255,.72) for secondary text (both ≥ 4.5:1 on --indigo).

## Type
- Display: "Bricolage Grotesque" (OFL, self-hosted woff2 in docs/assets/fonts,
  700/800). It is a modern grotesk with character. Pending user approval to download.
  Fallback stack until then: "Avenir Next", "Segoe UI Variable Display", system-ui.
- Text: system-ui stack (SF Pro / Segoe UI Variable / Roboto) at 400/600.
- Scale: 13, 15, 17 (body), 21, 28, 40, 64 px; the hero h1 is clamp(44px, 7vw, 88px),
  letter-spacing -0.03em, line-height 0.98.
- Wordmark (header, 2 rows, per user): row 1 "SUSAN" 22 px 800, letter-spacing
  .04em; row 2 "Social Understanding & Solutions through AI-Agent Networks"
  11 px 500, 72% opacity. Desktop only: row 2 can wrap to 2 lines at max-width 260 px.
- Community section headings in ALL CAPS, as the user specified: 13 px 700,
  letter-spacing .14em, --link colour, followed by a 28 px sentence-case h3.
  This is the only all-caps use on the site.

## Layout
- Container 1200 px; text measure 68ch; left-aligned.
- Header: sticky, background rgba(251,252,254,.82) with backdrop-filter
  blur(14px), 1 px bottom border rgba(22,29,69,.08). Nav = text links; the active
  item is an --indigo pill with white text. Below 860 px, a "Menu" button opens a
  full-screen indigo sheet with 32 px links (works without JS via <details>).
- Home:
```
┌ sticky header: SUSAN / small line ......... nav pills ┐
████████████████ INDIGO HERO (batik 8%) ███████████████
█ h1 88px  "Agents for       │   ◯───◯               █
█           society."        │   │ ◉ │  living net    █
█ 19px lead (2 lines)        │   ◯───◯  + Susanna     █
█ [Start with Teaching] [Meet Susanna · soon]         █
████████████████████████████████████████████████████████
  bento index (one 20px radius, flat, no shadow):
  ┌──────────── Teaching (indigo, 2 col) ──┐┌ Community ┐
  │ UG / PG chips, "13 weeks · Roadshow"   ││ lagoon bg  │
  └────────────────────────────────────────┘│ Susanna img│
  ┌ Materials ┐┌ Grant & Publication ┐┌ About┘──────────┘
  (mist)      (paper + 1px border)    (mist)
  footer: batik band + indigo
```
  The bento sizes encode importance: Teaching and Community are primary.
- Inner pages: a "page hero": a 120 px tall indigo band with the h1 in white 64 px
  and a 1-line lead; then content on paper.
- Tabs (Teaching: Undergraduate | Postgraduate; Grant & Publication: Grants
  | Publications): segmented control on --mist, active segment --indigo with
  white text; WAI-ARIA tabs (role=tablist/tab/tabpanel, arrow keys,
  Home/End); the URL hash (#undergraduate, #postgraduate, #grants,
  #publications) selects a tab. Without JS, all panels show stacked with their h2.
- Teaching UG panel: a row of fact chips (13 weeks, 3-hour sessions, in person,
  team project, Roadshow), then aims, outcomes (a 2-column grid of numbered
  outcome tiles; the numbers are real ILO numbers), a schedule as a 13-step
  vertical timeline (a true sequence, so numbering is justified), and Week 13 in
  plumeria. PG panel: an empty state: "Postgraduate course details are
  coming soon."
- Community: four sections in this order with the uppercase headings
  STUDENT PROJECT SHOWCASE, PROGRAMME LEADER, PARTNER, AI ASSISTANT.
  Showcase = a project grid (cards: image 16:9, title, team, cohort) plus "How to
  submit" steps; leader = a profile card (photo, name, role, bio): placeholder
  until supplied; partner = a logo row: placeholder; AI assistant = a lagoon
  panel with the Susanna image, coming-soon text, a "Soon" badge.
- Susanna floating button: stays (64 px, bottom-right); popover restyled
  as an indigo card with white text.

## Motion
Only the hero sequence (above), plus responsive motion: tab panel cross-fade
150 ms, menu sheet slide 200 ms, Susanna popover scale-in 150 ms. No scroll-
reveal, and no hover lift on cards (hover = border colour only).

## Check against defaults (frontend-design skill)
- Cream + serif + terracotta? No: cool white, indigo, lagoon; grotesk.
- Black + acid accent? No: deep indigo (not #111), with plumeria from the
  logo's flower, so the accent has a source.
- SaaS card kit? A risk with the bento. Mitigated: tiles differ in size and
  colour by importance; flat, no shadows, no gradients; texture comes only
  from batik.
- Eyebrow caps everywhere? Only on the Community headings, because the user
  asked for them.
- Numbered markers? Only for ILOs (real numbers) and weeks (a real sequence).
- Changed after the check: I dropped a planned gradient on the hero (a default
  look) in favour of the flat indigo + batik texture, and dropped hover lift on
  the bento tiles.
