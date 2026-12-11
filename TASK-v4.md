# TASK-v4

- Project: susan-cohass-platform
- Version: v4
- Date: 2026-12-11
- Status: active
- Supersedes: TASK-v3.md

## Objective

Design, build, and launch the course platform at https://susan-cohass.github.io
for students of *Social Understanding & Solutions through AI-Agent Networks*:
a Jekyll site with six sections, a student project showcase with consent, and
the Susanna AI assistant.

## Background

User decisions (2026-12-11): Jekyll; English only; sections Home, Teaching,
Materials, Grant & Publication, Community, About; design reference
https://ai.lingnan.top/ (strengths to borrow: clear audience statement at the
top of the home page, large cards linking to each section, materials grouped
by cohort, licence shown openly; leave out its live-stats panel). Susanna is
an AI assistant: a clickable icon on Home that opens a chat, and a Q&A helper
in Community.

## v4 changes (user, 2026-12-11)
- v1 design rejected as "not modern". Redesign per
  tasks/261211-redesign/design-system-v2-cc.md, using the frontend-design skill.
- Header wordmark: "SUSAN" in bold on row 1; the full name in much smaller text on row 2.
- Teaching: tabs Undergraduate | Postgraduate (different content; PG content
  pending from the user).
- Grant & Publication: tabs Grants | Publications.
- Community: headings STUDENT PROJECT SHOWCASE, PROGRAMME LEADER, PARTNER,
  AI ASSISTANT.

- User 2026-12-11: font Bricolage Grotesque approved (self-hosted, OFL; licence
  file kept with the font). Headline "Agents for society." kept.
- User 2026-12-11: fictional SAMPLE content approved as placeholder (PG course,
  grants, publications, leader, partners, projects, materials, team). Rules:
  fictional entities only; `sample: true` on every item; a visible "Sample content"
  label on the page; replacing it before public release is recommended, and pushing
  sample content to the live site needs explicit user approval.

## Scope

Phases:

- **P1 Design (cc):** sitemap, URL scheme, `design-system-cc.md`, page
  wireframes, Susanna placeholder design, showcase template with consent footer.
- **P2 Content (agy):** copy for all six sections from user-provided
  materials; consent statement wording; a short Susanna "coming soon" blurb.
- **P3 Build (codex):** Jekyll scaffold in `docs/`, layouts/includes, a
  `_projects` collection whose pages show the consent statement at the bottom, materials grouped by
  cohort, Susanna "coming soon" placeholder (logo only).
- **P4 Susanna backend: ON HOLD** until the user moves the service onto a
  server. Until then Susanna appears only as her logo, a placeholder that
  says the assistant is coming soon (Home icon + Community note). There is no
  chat UI, and no API calls.
- **P5 Release (cc):** review, user approval, push, Pages settings.

Out of scope: user accounts, forms storing student data, analytics.

## Inputs

- `susanna/` logos (site logo and Susanna avatar unless the user supplies
  another)
- `content/classified-course-design.docx`: CONFIDENTIAL, gitignored. Only cc
  reads it. Website-safe facts are pulled into
  `tasks/261211-site-content/inputs/course-facts-cc.md`, and agents use that
  file only.
- Grants/publications, About bios, materials files, student projects and
  consent statements: **to be provided by the user**

## Required deliverables

1. `tasks/261211-site-design/` with brief, plan, `design-system-cc.md`, sitemap
2. `tasks/261211-site-content/02-content-agy.md`
3. `tasks/261211-site-build/03-implementation-codex.md` + Jekyll site in `docs/`
4. `.github/workflows/pages.yml` (approved 2026-12-11: Actions build)
5. `04-review-cc.md` per task

## Agent assignments

- cc: P1, P5, all reviews
- agy: P2
- codex: P3 (and P4 if approved)

## Acceptance criteria

- `jekyll build` succeeds with no warnings; all six sections reachable from
  the nav at desktop and 360 px widths
- No broken internal links; WCAG AA contrast; keyboard-operable chat widget
- Every published project shows its consent statement at the bottom; projects
  without `consent:` are not published
- No API keys, student private data, confidential course-design details
  (rubrics, weights, partners, contacts), or unapproved third-party requests
- User approves the design (P1) and the release (P5)

## Validation commands

```
bundle exec jekyll build --source docs --destination _site
bundle exec jekyll serve --source docs
git status && git diff --stat
grep -rniE "api[_-]?key|sk-[a-z0-9]|secret" docs/ || echo "no secrets"
```

## Risks

- API key exposure → proxy only; secret scanning in review.
- Susanna cost/abuse → rate limits, budget cap, model choice (P4 decision).
- Student chats may contain personal data → privacy notice, no logging by
  default.
- Confidential source leakage → gitignored; agents get the cleaned facts file only.
- Consent → statement in front matter; signed records kept off-repo.

## Change log

- 2026-12-11: v1 drafted (governance migration).
- 2026-12-11: v2 — Jekyll, six sections, Susanna, Community showcase with
  consent, phased plan.
- 2026-12-11: P1 design, P2 content (conditional pass), P3 build (conditional pass) done; awaiting user design review before P5.
- 2026-12-11: v4: redesign plus tabs and new Community structure.
- 2026-12-11: redesign + sample content built (conditional pass); awaiting user review.
- 2026-12-11: v3: Actions build and local Jekyll approved; Susanna backend
  on hold, logo placeholder only; confidential course-design input added.

## Approval

- [x] User approved plan, Actions build, local Ruby/Jekyll install (2026-12-11)
