# 00-brief: sample (placeholder) content (agy)

- Task: 261211-sample-content · Spec: TASK-v4.md · Agent: agy · Owner: cc
- User instruction (2026-12-11): "generate a fake PG course as a placeholder; use fake
  content for now for the other pages."

## Objective
Write realistic but clearly fictional SAMPLE content so the redesigned site
can be reviewed with filled pages. It will be replaced by real content later.

## Hard rules (the repo is public; fakes must never pass as real)
- Every person, organisation, grant, funder, journal and project is FICTIONAL.
  Do not use real people, real companies, real universities, real funders or
  real journals. Use names that are plausible but invented. Prefix funders and
  venues with "Sample" (e.g. "Sample Foundation for Civic AI", "Sample Journal of
  Agentic Social Science").
- Do not use the real course facts for the PG course beyond its shared theme
  (AI agents for social problems). Write a distinct postgraduate course.
- No real URLs except "#". No DOIs. No email addresses.
- Every YAML item includes `sample: true`.
- Inputs allowed: ../261211-content/… is not needed. Read only AGY.md and
  ../261211-site-content/inputs/course-facts-cc.md (for theme and tone only).
  Do not read content/ or docs/.

## Deliverables in 02-content-agy.md (one H2 per block; YAML in fenced blocks, ready to paste)
1. `pg_course`: title (a fictional PG course, e.g. "Agentic Systems for Public
   Policy"), level "Postgraduate", facts (weeks, session length, format), a
   3-sentence overview, 4 aims, 6 learning outcomes, a 13-week schedule (week, theme),
   assessment kinds (no weights).
2. `grants.yml`: 3 grants (title, funder, period e.g. 2026–2028, role, summary ≤35 words, url "#").
3. `publications.yml`: 5 items (authors with fictional names, year, title,
   venue, type: journal/working paper/report, summary ≤25 words, url "#").
4. `leader.yml`: name (fictional, e.g. "Dr Mei Lin Tan (sample)"), role "Programme
   leader", bio ≤70 words, photo "" , photo_alt "", link "#".
5. `partners.yml`: 3 fictional organisations (name, type, one-line role); no logos.
6. Three community projects as Jekyll front matter + 120–180 word body each, following
   the project structure (overview, problem, agent architecture, verification,
   reflection), with `authors` (fictional), `cohort: "Sample cohort"`, `summary`,
   `consent: {statement: "Sample consent statement for demonstration only.", date: "2026-12-11"}`.
7. `materials.yml`: 2 cohorts ("Sample cohort A", "Sample cohort B"), each with 4 items
   (title, type: slides/lab guide/case, url "#").
8. About: instructor/team block (2 fictional people, ≤40 words each) + a licence line
   "Sample: licence to be confirmed".

## Output
Only `02-content-agy.md` in this folder. End with the AGY.md completion report.
