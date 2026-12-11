# 04-review-cc: redesign v2 + sample content

**Decision: conditional pass.** Ready for the user's design review; not released.

## Process note
The first Codex launch hung for 2h45m on stdin (cc's invocation error; fixed, and
documented in CLAUDE.md "Agent invocation"). The second run completed. Its sandbox blocked
headless Chrome, so cc did the visual QA.

## Verified by cc
- jekyll build: no warnings; check-site.sh: pass; check_consent.rb: pass.
- Screenshots (artifacts/): home, teaching, community, grants at 1440 px; 360 px iframes
  of home/teaching/community and community/teaching#postgraduate/grants.
- The spec matches: the 2-row wordmark, indigo hero + batik, the living network with Susanna,
  bento, page hero bands, UG|PG and Grants|Publications tabs (the hash selects them),
  the four Community sections with uppercase headings, the Susanna placeholder, and the
  Bricolage Grotesque font (self-hosted, with OFL.txt).
- Sample content: "Sample content" tags render on the PG course, grants, publications,
  projects and leader; the data keeps `sample: true`.

## Defects fixed by cc
1. Community uppercase labels blew up to 32 px on mobile (`.page h2` specificity): fixed.
2. The bento left About orphaned beside a gap: a 3-column grid on desktop.
3. The project cards' image area was blank: a batik pattern placeholder.
4. The wordmark's row 2 broke at "AI-/Agent": widened.

## Follow-up (non-blocking)
- Some network edges are drawn twice (Problem→Susanna, Susanna→Verifier): tidy the SVG.
- The floating Susanna button overlaps text at the bottom of the screen on mobile:
  consider 48 px on small screens.
- A keyboard/screen-reader pass on the tabs and popover in a real browser.
- Font: 400 KB TTF; convert to WOFF2 (needs a fonttools install, so user approval).
- Sample content must be replaced or explicitly approved before public release.
