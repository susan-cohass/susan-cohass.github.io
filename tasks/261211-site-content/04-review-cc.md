# 04-review-cc: site content v1

**Decision: conditional pass.** The copy is accepted as input to 261211-site-build, with
the corrections below applied by Codex during placement.

## Verified
- Agy read only the authorized inputs and wrote only 02-content-agy.md (git status checked).
- All 7 entries are present. The course facts match course-facts-cc.md line by line. There are no weights, partners,
  venues or contacts. The gaps are marked TODO(user). Word limits are respected.

## Required corrections (binding for codex)
1. Community, "How to submit" step 1: remove the link to `/community/projects/<slug>/`
   (it would be broken). Use plain text: "Follow the project page structure".
2. The project front matter follows sitemap-cc.md (`authors: []`, `cohort`, `summary`,
   `consent: {statement, date}`), not agy's `authors:` string / `consent_date`.
   Consent block = consent.statement + "Consent recorded on {date}" + removal note.
3. Drop the example cohort "AY2025/26 Semester 2" (the course starts AY2027/28). Show
   the empty-state line "Cohort materials will appear here." instead.
4. Render the TODO(user) markers as HTML comments only. A visitor sees a neutral
   empty state, never the literal word TODO.
5. Remove the "Alt text suggestion" lines. Use the alt text "Susanna, the course's AI assistant".

## Remaining risks
Contact channel, licence, bios, grants, cohorts: all pending from the user.
