# TASK-v2

- Project: susan-cohass-platform
- Version: v2
- Date: 2026-12-11
- Status: superseded
- Supersedes: TASK-v1.md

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

## Scope

Phases:

- **P1 Design (cc):** sitemap, URL scheme, `design-system-cc.md`, page
  wireframes, Susanna widget design, showcase template with consent footer.
- **P2 Content (agy):** copy for all six sections from user-provided
  materials; consent statement wording; Susanna persona and greeting text.
- **P3 Build (codex):** Jekyll scaffold in `docs/`, layouts/includes, a
  `_projects` collection whose pages show the consent statement at the bottom, materials grouped by
  cohort, Susanna chat UI with a **stub/offline mode** (no live API).
- **P4 Susanna backend (separate approval):** server-side proxy holding the
  LLM key, rate limiting, answers grounded in site content, privacy notice.
  Not started until the user decides provider, host, and budget.
- **P5 Release (cc):** review, user approval, push, Pages settings.

Out of scope: user accounts, forms storing student data, analytics.

## Inputs

- `susanna/` logos (site logo and Susanna avatar unless the user supplies
  another)
- Course materials, syllabus, grant/publication list, student projects and
  consent statements: **to be provided by the user**

## Required deliverables

1. `tasks/261211-site-design/` with brief, plan, `design-system-cc.md`, sitemap
2. `tasks/261211-site-content/02-content-agy.md`
3. `tasks/261211-site-build/03-implementation-codex.md` + Jekyll site in `docs/`
4. `.github/workflows/pages.yml` (only if approved)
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
- No API keys, student private data, or unapproved third-party requests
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
- Ruby/Jekyll local install needed → requires user approval.
- Consent → statement in front matter; signed records kept off-repo.

## Change log

- 2026-12-11: v1 drafted (governance migration).
- 2026-12-11: v2 — Jekyll, six sections, Susanna, Community showcase with
  consent, phased plan.
- 2026-12-11: superseded by TASK-v3.

## Approval

- [ ] User approves TASK-v2 and the phase plan
