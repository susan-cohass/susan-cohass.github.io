# Content brief

- **Task**: `261211-site-content` (Spec: `TASK-v3.md`, P2)
- **Agent**: Antigravity (`agy`)
- **Audience**: Students and alumni of *Social Understanding and Solutions through AI-Agent Networks*
- **Style**: Plain, warm, confident; second person ("you"); short paragraphs; descriptive link text; British/Singapore English spelling; no hype words.
- **Pages drafted**:
  1. Home (`/`)
  2. Teaching (`/teaching/`)
  3. Materials (`/materials/`)
  4. Grant & Publication (`/grants-publications/`)
  5. Community (`/community/`)
  6. Community project template (`/community/projects/<slug>/`)
  7. About (`/about/`)

---

# Page drafts

## Home (`/`)

```yaml
title: "Social Understanding and Solutions through AI-Agent Networks"
description: "Course hub for students and alumni building verifiable AI-agent solutions to real social, organisational and economic problems."
permalink: /
```

# Social Understanding and Solutions through AI-Agent Networks

Build verifiable AI-agent solutions to real social problems — for students and alumni of *Social Understanding and Solutions through AI-Agent Networks*.

Welcome to the course platform. Here you can revisit the 13-week syllabus, browse cohort materials and references, and explore student-built agentic projects. Whether you are taking the course now or continuing your work as an alumnus, this hub brings our shared resources and community together in one place.

### Explore the platform

- **[Teaching](/teaching/)**  
  See what the course covers, how seminars, labs and team projects work, and follow the full 13-week schedule from foundations to the final Roadshow.

- **[Materials](/materials/)**  
  Access cohort-organised course materials, our core agentic toolchain, and curated tutorials, documentation and social-science readings on AI agents.

- **[Grant & Publication](/grants-publications/)**  
  Browse research grants, papers and public outputs connected to the course and its wider work on AI-agent networks.

- **[Community](/community/)**  
  Learn together through small-problem observations, explore the student project showcase, and find out how to submit your own project with consent.

- **[About](/about/)**  
  Learn more about the course platform, the team behind it, our AI assistant Susanna, and how this site is licensed.

### Susanna (Coming soon)

*Alt text suggestion for logo: "Susanna, the course AI assistant logo."*

Meet Susanna, our course AI assistant. She is coming soon to help you explore course materials and community questions.

---

## Teaching (`/teaching/`)

```yaml
title: "Teaching"
description: "Course overview, aims, learning outcomes, teaching approach, 13-week schedule and assessment kinds for the AI-agent networks course."
permalink: /teaching/
```

# Teaching

## Course overview

*Social Understanding and Solutions through AI-Agent Networks* is an introductory undergraduate course delivered across 13 weekly 3-hour sessions, mostly in person. It combines case-led seminars, hands-on labs, an interdisciplinary team project, and a final live showcase ("Roadshow").

## Course aims

This course helps you understand how AI agents work and why AI-agent services are changing the way social, organisational and economic problems are identified and solved. Today, small units — individuals, one-person companies and community groups — can deliver real services using agentic tools.

Across the semester, you will:

- Define real problems bottom-up from society rather than starting from technology alone.
- Turn vague ideas into clear, executable tasks and build standardised, verifiable agent projects and tools, including skills, knowledge bases and automations.
- Verify AI outputs systematically and judge when AI should — and should not — be used, weighing privacy, fairness and accountability.
- Work in a team to build and present an agentic solution to a real social problem in Singapore or the region.

## Learning outcomes

By the end of the course, you will be able to:

1. Explain how AI agents work, including their components, capabilities, limits and failure modes (such as hallucination, bias and over-reliance).
2. Define a real social, organisational or economic problem bottom-up, using at least one social-science lens.
3. Translate a vague idea into an executable task specification with acceptance criteria and a clear human–AI division of labour.
4. Build standardised, verifiable agentic projects and tools with tests, logs and version control.
5. Transfer methods to real settings and integrate agents into a working team system while managing reliability and risk.
6. Evaluate and justify AI-use decisions, including recognising when AI is not warranted.
7. Communicate a delivered agentic solution and its supporting evidence honestly to non-technical stakeholders.

## How the course is taught

- **Case-led seminars**: Each seminar opens with a real AI-agent product. Together, we examine what it delivers, who it serves and what can go wrong.
- **Hands-on labs**: You replicate a worked case step by step, then transfer the same method to your own life, study, research or work.
- **Interdisciplinary team project**: You work in teams of about five students from at least two disciplines. Each member owns one agent component (such as collector, analyst, writer or verifier) and validates it against four test types: normal, known error, rephrased and out-of-scope.
- **Shared community**: Throughout the semester, you contribute weekly "small problem" observations and follow a class channel tracking emerging AI-agent products.

## 13-week schedule

| Week | Theme |
| --- | --- |
| Week 1 | Intro: AI agents, bottom-up problem-solving |
| Week 2 | Agentic workbench |
| Week 3 | Ideas to executable tasks |
| Week 4 | Skills and reusable tools (guest talk TBC) |
| Week 5 | Data–analysis–report workflow |
| Week 6 | Knowledge bases, tool calling, automation |
| Week 7 | Technical review: problem to agent design |
| Week 8 | Practical check and critical review: when is an agent warranted? |
| Week 9 | One-person companies and AI-native organisations (field visit TBC) |
| Week 10 | Multi-agent coordination |
| Week 11 | Team integration studio |
| Week 12 | Responsible and accountable AI |
| Week 13 | Final project Roadshow (live demos) |

## Assessment

Your work in the course is assessed through five components:

- Participation
- Group work
- Practical check
- Individual agent component
- Final team project

---

## Materials (`/materials/`)

```yaml
title: "Materials"
description: "Cohort-organised course materials, core agentic toolchain, and curated tutorials, documentation and readings for the course."
permalink: /materials/
```

# Materials

This page gathers the tools, readings and cohort materials used in *Social Understanding and Solutions through AI-Agent Networks*. Use it to set up your workbench, revisit key concepts, or explore further reading after the semester ends.

## Course materials by cohort

Course slides, lab guides and worked cases are organised by cohort so you can find the exact version used in your semester.

- `TODO(user): Add cohort names (e.g. AY2025/26 Semester 2) and links to each cohort's materials.`

## Core toolchain

During the course, you build an agentic workbench using rules files, model providers and version control, alongside tools for skills, knowledge bases, tool calling and automation. Key public tools referenced in the course include:

- [Claude Code documentation](https://docs.claude.com) — official documentation for working with Claude Code.
- [CC Switch on GitHub](https://github.com/farion1231/cc-switch) — utility for switching model provider configurations.
- [Gemini API and Google AI Studio](https://ai.google.dev) — developer platform and API documentation for Gemini models.
- `TODO(user): Confirm whether any additional public tools or setup guides should be listed here.`

## References and readings

### Practical guides and tutorials

- [Hello-Agents open tutorial by Datawhale](https://datawhalechina.github.io/hello-agents/) — open tutorial introducing AI agents and agentic workflows.
- [Building Effective Agents by Anthropic (2024)](https://www.anthropic.com/engineering/building-effective-agents) — engineering guide to designing reliable agent patterns.

### Social science and AI research

- Grossmann et al. (2023). AI and the transformation of social science research. *Science*, 380(6650).
- Bail (2024). Can generative AI improve social science? *PNAS*, 121(21).
- Horton (2023). Large language models as simulated economic agents. *NBER WP* 31122.
- Ziems et al. (2024). Can LLMs transform computational social science? *Computational Linguistics*, 50(1).

---

## Grant & Publication (`/grants-publications/`)

```yaml
title: "Grant & Publication"
description: "Research grants, academic publications and public outputs associated with Social Understanding and Solutions through AI-Agent Networks."
permalink: /grants-publications/
```

# Grant & Publication

This page records research grants, academic papers and related public outputs connected to *Social Understanding and Solutions through AI-Agent Networks*. Entries will be added as projects are awarded and published.

## Grants

`TODO(user): Add funded grant entries (title, funder, period, role and short summary).`

### Example entry format

- **[Grant title]** — Funder, YYYY–YYYY. Brief one- to two-sentence summary of the project's scope and link to a public announcement (if available).

## Publications

`TODO(user): Add published papers, working papers or public reports with author names, venue, year and links.`

### Example entry format

- **Author(s) (YYYY).** *Title of paper or report.* Venue / Publisher. [Read the paper (URL)] — One-sentence summary of the contribution.

---

## Community (`/community/`)

```yaml
title: "Community"
description: "Learn together through small-problem observations, explore the student project showcase, and see how to submit your own project."
permalink: /community/
```

# Community

This course is built around learning together. Alongside seminars and labs, students share weekly "small problem" observations from everyday life, discuss emerging AI-agent products in the class channel, and demonstrate their team projects at the final Roadshow.

## Student project showcase

The showcase highlights real-world agentic solutions built by students for social, organisational and economic problems in Singapore and the region. Every published project includes a clear statement of author consent at the bottom of its page.

- `TODO(user): Add links to published student project pages once consent has been recorded.`

## How to submit your project

If you took the course and would like your team's project featured in the showcase:

1. **Prepare your project summary**: Use the [Community project template](/community/projects/<slug>/) structure so readers can understand the problem, your agent architecture, how you tested it, and what you learnt.
2. **Confirm author consent**: Every listed author must provide written consent before the project is published on this public site. Signed consent records are stored off-repository, and a standard consent statement appears at the bottom of your project page.
3. **Send your submission**: `TODO(user): Add the official submission channel or contact instructions (e.g. email address or submission form).`

## Susanna Q&A (Coming soon)

*Alt text suggestion for icon: "Susanna, the course AI assistant."*

A community Q&A powered by Susanna is planned for this space. It is currently on hold while we prepare the backend service — check back soon.

---

## Community project template (`/community/projects/<slug>/`)

```yaml
title: "Project title"
description: "Short one-sentence summary of the student-built AI-agent project and the social problem it addresses."
permalink: /community/projects/<slug>/
authors: "Author names or team name"
cohort: "TODO(user): Cohort name"
consent_date: "YYYY-MM-DD"
```

# {{ page.title }}

*Alt text suggestion for hero/demo image: "Screenshot or architecture diagram of the [Project title] AI-agent workflow."*

## Overview

A concise two- to three-sentence summary of what your agentic solution does, who it serves, and what you demonstrated at the Roadshow.

## The social problem

Describe the real social, organisational or economic problem you identified bottom-up, and the social-science lens you used to frame it.

## Agent architecture and workflow

Explain how you translated the problem into executable tasks, how work is divided between humans and AI, and what each team member's agent component (such as collector, analyst, writer or verifier) handles.

## Verification and testing

Summarise how you tested your system across normal, known error, rephrased and out-of-scope cases, along with any key limits or failure modes you found.

## Outcomes and reflection

Share what worked, what you would change next, and where AI was — or was not — warranted.

## Team

- **Authors**: `{{authors}}`
- **Cohort**: `TODO(user): Cohort name`
- **Links**: `TODO(user): Optional link to public demo, repository or report.`

---

> **Consent statement**: This project is published with the explicit written consent of {{authors}}, recorded on {{date}}. Signed consent records are maintained off-repository by the course team. To request an update or removal, please contact the course team via `TODO(user): Add official contact channel`.

---

## About (`/about/`)

```yaml
title: "About"
description: "About Social Understanding and Solutions through AI-Agent Networks, the course platform, Susanna, the teaching team and site licensing."
permalink: /about/
```

# About

## About the course and platform

*Social Understanding and Solutions through AI-Agent Networks* is an introductory undergraduate course focused on building standardised, verifiable AI-agent solutions to real social, organisational and economic problems.

This website is the public home for students and alumni of the course. It brings together the course overview, cohort materials, curated references, research outputs and the student project showcase in one accessible place.

## Who is Susanna?

*Alt text suggestion for logo: "Susanna, the course AI assistant logo."*

Susanna is the AI assistant for this course platform. She is being designed to help students and alumni navigate course materials and community Q&A. Susanna is currently on hold while the backend service is being prepared — she will launch here soon.

## Instructor and team

- `TODO(user): Add instructor and teaching team names, roles, short bios and optional photos (with alt text).`
- `TODO(user): Add official contact channel for course and website enquiries.`

## Licence

- `TODO(user): Specify the licence for site text, code and course materials (e.g. CC BY 4.0 / MIT).`

---

# Sources

Every course fact in this draft is drawn exclusively from `tasks/261211-site-content/inputs/course-facts-cc.md` and `project.yaml`:

- **Course title, level, 13 weekly 3-hour sessions, mostly in person, format (case-led seminars, hands-on labs, team project, final showcase "Roadshow")**: `inputs/course-facts-cc.md` → *Identity*
- **Course aims (how AI agents work, small units delivering real services, bottom-up problem definition, executable tasks, standardised verifiable projects/tools, verifying outputs, privacy/fairness/accountability, Singapore or regional social problem)**: `inputs/course-facts-cc.md` → *Aims*
- **7 learning outcomes**: `inputs/course-facts-cc.md` → *Learning outcomes*
- **Core topics and workbench concepts (rules files, model providers, version control, skills, knowledge bases, tool calling, automation)**: `inputs/course-facts-cc.md` → *Topics*
- **13-week schedule (W1–W13)**: `inputs/course-facts-cc.md` → *Weekly themes*
- **Teaching methods (seminar opening with real product, lab replication and transfer, teams of ~5 from ≥2 disciplines, component ownership, 4 test types, weekly "small problem" observations, class channel) and 5 assessment kinds (no weights)**: `inputs/course-facts-cc.md` → *How it is taught*
- **Public references and toolchain links (Datawhale Hello-Agents, Anthropic 2024, Claude Code docs, CC Switch, Gemini API / Google AI Studio, Grossmann et al. 2023, Bail 2024, Horton 2023, Ziems et al. 2024)**: `inputs/course-facts-cc.md` → *Public references*
- **Platform metadata (audience, 6 sections, Susanna name/placement/on-hold status, showcase consent policy — per-project statement at bottom, signed records off-repo)**: `project.yaml`

---

# Open questions

All missing facts are marked `TODO(user)` in the drafts above:

1. **Materials — cohort names & links**: `TODO(user): Add cohort names (e.g. AY2025/26 Semester 2) and links to each cohort's materials.`
2. **Materials — additional tools**: `TODO(user): Confirm whether any additional public tools or setup guides should be listed here.`
3. **Grant & Publication — grants**: `TODO(user): Add funded grant entries (title, funder, period, role and short summary).`
4. **Grant & Publication — publications**: `TODO(user): Add published papers, working papers or public reports with author names, venue, year and links.`
5. **Community — showcase entries**: `TODO(user): Add links to published student project pages once consent has been recorded.`
6. **Community — submission channel**: `TODO(user): Add the official submission channel or contact instructions (e.g. email address or submission form).`
7. **Community project template — contact channel**: `TODO(user): Add official contact channel` for update/removal requests in the consent statement.
8. **About — instructor & team**: `TODO(user): Add instructor and teaching team names, roles, short bios and optional photos (with alt text).`
9. **About — contact channel**: `TODO(user): Add official contact channel for course and website enquiries.`
10. **About — licence**: `TODO(user): Specify the licence for site text, code and course materials (e.g. CC BY 4.0 / MIT).`

---

# Completion report

- **Files read**:
  - `AGY.md`
  - `project.yaml`
  - `tasks/261211-site-content/00-brief.md`
  - `tasks/261211-site-content/01-plan.md`
  - `tasks/261211-site-content/inputs/course-facts-cc.md`
- **File written**:
  - `tasks/261211-site-content/02-content-agy.md`
- **Uncertainties**:
  - For the academic references in *Materials* (Grossmann et al. 2023, Bail 2024, Horton 2023, Ziems et al. 2024), `inputs/course-facts-cc.md` provided journal/working-paper citations without URLs, so no URLs were invented.
  - In the *Community project template*, `{{authors}}` and `{{date}}` are kept verbatim as requested in `00-brief.md`; Codex can map these to Jekyll Liquid front-matter variables (e.g. `{{ page.authors }}` and `{{ page.consent_date }}`) during site build.
- **Decisions needed from Claude (`cc`) or the user**:
  - Review and accept the copy against `00-brief.md` (word limits, tone, factuality).
  - Supply the `TODO(user)` items listed under *Open questions* before or after the initial site build.
