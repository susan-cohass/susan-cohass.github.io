# 00-brief: site content v1 (agy)

- Task: 261211-site-content · Spec: TASK-v3.md (P2) · Agent: agy · Owner: cc

## Objective
Draft English web copy for all six sections of the course platform, ready
for placement into Jekyll pages.

## Inputs (only these)
- `inputs/course-facts-cc.md`: cleaned course facts (sole source of course facts)
- `../../project.yaml`, `../../AGY.md`

## Prohibited
- Reading anything under `content/` (confidential), `docs/`, or other tasks.
- Inventing facts: dates, people, bios, grants, publications, partners,
  venues, grading weights, student projects. Use `TODO(user): …` instead.
- Editing any file except the output file.

## Pages and URLs (fixed by cc)
| Page | URL | Must contain |
|---|---|---|
| Home | `/` | hero: one-line promise + who it's for (≤25 words); 2–3 sentence intro; 5 section cards (title + ≤30-word blurb each) for Teaching, Materials, Grant & Publication, Community, About; Susanna placeholder blurb (≤25 words: assistant coming soon) |
| Teaching | `/teaching/` | course overview; aims; 7 learning outcomes; how it is taught; 13-week schedule as a table (Week, Theme); assessment kinds (no weights) |
| Materials | `/materials/` | intro; how materials are organised by cohort (cohort names TODO); toolchain list; references list with links as given |
| Grant & Publication | `/grants-publications/` | intro + two empty, well-labelled sections with TODO(user) placeholders and an example entry format |
| Community | `/community/` | intro (learn together, showcase, small-problem observations); showcase intro; "how to submit your project" steps incl. consent requirement; Susanna Q&A coming-soon note |
| Community project template | `/community/projects/<slug>/` | section headings for a project page + the standard consent statement shown at the bottom (template with {{authors}}, {{date}}) |
| About | `/about/` | about the course & platform; who Susanna is (AI assistant, coming soon); instructor/team TODO(user); licence TODO(user) |

## Style
Plain, warm, confident; second person ("you"); short paragraphs; descriptive
link text; British/Singapore English spelling. No hype words ("revolutionary",
"cutting-edge"). Each page also gets: `title`, `description` (≤155 chars for SEO).

## Output
`02-content-agy.md` in this folder, following AGY.md output format: one H2
per page, front-matter suggestions as a YAML block, Markdown body.

## Acceptance criteria
- All 7 entries present; every course fact traceable to course-facts-cc.md
- No fabricated facts; all gaps marked TODO(user)
- No grading weights, partners, venues, contacts
- Word limits respected
