# TASK-v1

- Project: susan-cohass-platform
- Version: v1
- Date: 2026-12-11
- Status: superseded
- Supersedes: none

## Objective

Set up governance and launch a first version of the course platform at
https://susan-cohass.github.io for students of *Social Understanding &
Solutions through AI-Agent Networks*.

## Background

Governance migrated from `~/github/autoresearch` (Claude orchestrates, Codex
implements, Antigravity writes), adapted from research studies to website
design, development, and maintenance. The repo has no commits yet; the only
assets are logos in `susanna/`.

## Scope

In scope (v1): governance files; sitemap and design direction; a static
site skeleton in `docs/` (home, about the course, resources, contact/FAQ);
local validation.
Out of scope until approved: logins, forms collecting student data, analytics,
third-party embeds, publishing any student work.

## Inputs

- `susanna/susanna-logo.jpeg`, `susanna/susanna-logo-small.jpeg`
- Course materials and page content: **to be provided by the user**

## Required deliverables

1. Governance: `CLAUDE.md`, `AGENTS.md`, `AGY.md`, `roles.yaml`,
   `project.yaml`, `TASK-v1.md` (done, pending approval)
2. `design-system-cc.md` + sitemap (cc)
3. Page copy drafts (agy)
4. Site skeleton in `docs/` (codex)
5. `04-review-cc.md` acceptance review

## Agent assignments

- cc: IA, design system, review, release
- agy: page copy and proofreading
- codex: implementation and validation checks

## Acceptance criteria

- Pages render locally from `docs/` at desktop and 360 px widths
- No broken internal links; WCAG AA contrast; keyboard navigable
- No student private data, secrets, or third-party requests
- User approves the design before the first push

## Validation commands

```
python3 -m http.server 8000 --directory docs
git status && git diff --stat
```

## Risks

- Public repo: accidental exposure of student data → privacy rules in all
  agent files; cc reviews every diff.
- Push deploys immediately → push only with approval; record rollback commit.
- Pages source must be set to `main` /`docs` in repo settings (user action).

## Open questions for the user

1. Pages and sections wanted (e.g. course overview, weekly modules, resources,
   showcase of student projects, alumni network, announcements)?
2. Languages (English only, or bilingual)?
3. Is "Susanna" the platform brand name to use with the logo?
4. Will student project work be showcased? If so, how is consent collected?
5. Stack: plain static HTML (proposed) or Jekyll / another generator?

## Change log

- 2026-12-11: v1 drafted by cc (governance migration).
- 2026-12-11: superseded by TASK-v2 (user answers: Jekyll, six modules, Susanna assistant, showcase with consent).

## Approval

- [ ] User approves TASK-v1 and governance files
