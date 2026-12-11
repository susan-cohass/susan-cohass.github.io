# 00-brief: redesign v2 (codex)

- Task: 261211-redesign · Spec: TASK-v4.md · Agent: codex · Owner: cc

## Objective
Rebuild the look and the structure of the existing Jekyll site in docs/ to match
design-system-v2-cc.md exactly. The content stays the same unless listed below.

## Inputs
- tasks/261211-redesign/design-system-v2-cc.md (binding; read all of it)
- the existing docs/ site (keep the data files, consent logic, scripts and workflow working)
- susanna/susanna-logo.jpeg

## Authorized paths
docs/** · scripts/** · (read-only: tasks/261211-sample-content/02-content-agy.md, 04-review-cc.md) · tasks/261211-redesign/03-implementation-codex.md ·
tasks/261211-redesign/artifacts/**

## Prohibited
content/ (do not open) · governance files · other task folders · the
.github/ workflow (no change needed) · git commit/push · network access
(the font is already in place: docs/assets/fonts/BricolageGrotesque-Variable.ttf,
a variable font with weights 200–800 and opsz/wdth axes, plus OFL.txt; keep both. Declare
@font-face { font-family:"Bricolage Grotesque"; src:url(.../BricolageGrotesque-Variable.ttf)
format("truetype"); font-weight:200 800; font-display:swap } using relative_url.)

## Required structure and copy changes
1. Header wordmark (all pages): <a class="wordmark"><strong>SUSAN</strong>
   <span>Social Understanding &amp; Solutions through AI-Agent Networks</span></a>
   Row 2 is much smaller, per the spec. Remove the old "SUSAN · …" text.
2. Home hero copy: h1 "Agents for society." and the lead "SUSAN teaches you to
   define real problems in Singapore and the region, and to solve them with
   networks of AI agents you can verify." Buttons: "Start with Teaching" (to
   /teaching/) and "Meet Susanna" with a small "Soon" badge (opens the Susanna
   popover). Keep the existing welcome paragraph out of the hero; drop it.
3. Home bento tiles, with these blurbs:
   Teaching: "Undergraduate and postgraduate courses: aims, outcomes and the weekly schedule."
   Community: "Student projects, the programme leader, partners and Susanna."
   Materials: "Tools, readings and cohort materials."
   Grant & Publication: "Funded work and papers from the programme."
   About: "The course, this platform and its licence."
4. Teaching (/teaching/): tabs Undergraduate (#undergraduate) | Postgraduate
   (#postgraduate). Move all current Teaching content into the UG panel and
   restructure it per the spec (fact chips, outcome tiles, 13-step timeline from
   _data/schedule.yml). PG panel: the empty state "Postgraduate course
   details are coming soon." Put the shared tab JS in docs/assets/js/tabs.js
   (vanilla, ≤ 80 lines, progressive enhancement).
5. Grant & Publication: tabs Grants (#grants) | Publications (#publications),
   each rendering its _data file with the existing empty states.
6. Community: exactly four sections in this order, each with an uppercase
   heading (as text in the HTML: STUDENT PROJECT SHOWCASE, PROGRAMME LEADER,
   PARTNER, AI ASSISTANT; not CSS text-transform, so screen readers
   read it as written; add lang hints only if needed):
   - Showcase: the current intro + project grid (consent-gated, as now) + the
     "How to submit" steps.
   - Programme leader: a profile card from new docs/_data/leader.yml (name, role,
     photo, photo_alt, bio, link). The file has all fields empty; the card shows
     the empty state "Programme leader profile coming soon." when name is empty.
   - Partner: a logo row from new docs/_data/partners.yml (empty list); empty
     state "Partner organisations will be listed here."
   - AI assistant: a Susanna panel (image, "Susanna is the course's AI
     assistant. She is not online yet. Soon she'll answer questions about the
     course here.", Soon badge).
7. All inner pages get the page hero band; the footer gets the batik band.
8. The Susanna popover gets the new style; same JS behaviour (≤ 40 lines).
9. The network SVG: 7 nodes including Susanna (use her 128 px image clipped to a
   circle as that node). Edge draw-in + one pulse, CSS only, plus a reduced-motion guard.
10. The batik motif: an inline SVG <pattern> in one include (docs/_includes/batik.html),
    original line art (diamond lattice with four-petal centres), no raster images.

11. SAMPLE CONTENT (user-approved placeholders): place every block from
    tasks/261211-sample-content/02-content-agy.md (accepted by cc; see
    04-review-cc.md there; you may read both):
    - pg_course → docs/_data/pg_course.yml, rendered in the Postgraduate tab with the
      same components as UG (replace the PG empty state);
    - grants/publications/leader/partners/materials → the matching docs/_data/*.yml;
    - the three projects → docs/_projects/*.md (published, with their consent block);
    - the About team + licence line → docs/about.md.
    Keep `sample: true` on every item. Wherever sample data renders, show a small,
    visible tag "Sample content" (plumeria background, indigo text) at the top of
    that section or card. The empty states remain for when a data file is empty.

## Quality bar
WCAG 2.2 AA contrast (verify the token pairs you use); visible focus (plumeria
ring); keyboard tabs per the WAI-ARIA tabs pattern; no layout overflow at 360 px;
no console errors; no external requests; one h1 per page; images with alt.

## Validation (run all; record them in 03-implementation-codex.md)
PATH as before (Homebrew Ruby 4.0 + gem user dir).
1. cd docs && bundle exec jekyll build -d ../_site: no warnings
2. ruby scripts/check_consent.rb; bash scripts/check-site.sh
3. grep -rniE "fetch\(|XMLHttpRequest|https?://fonts|cdn" _site: nothing
4. Screenshots with headless Chrome into tasks/261211-redesign/artifacts/:
   desktop 1440×900 for /, /teaching/, /community/, /grants-publications/;
   mobile: serve _site and screenshot an HTML page holding 360 px-wide iframes
   (headless can't size windows < 500 px). Delete _site afterwards.

Done = all of the above, the report written, no commit.
