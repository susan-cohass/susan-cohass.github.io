# Content brief

- **Task:** `261211-sample-content`
- **Requested by:** `cc` (per user instruction, 2026-12-11)
- **Purpose:** Provide realistic, clearly fictional sample content so the redesigned website can be reviewed with filled pages before real content is supplied.
- **Blocks drafted:**
  1. `pg_course` (fictional postgraduate course)
  2. `grants.yml` (3 sample grants)
  3. `publications.yml` (5 sample publications)
  4. `leader.yml` (sample programme leader profile)
  5. `partners.yml` (3 sample partner organisations)
  6. Three sample community projects (Jekyll front matter + 120–180 word body each)
  7. `materials.yml` (2 sample cohorts, 4 items each)
  8. About (2 fictional team members + sample licence line)

---

# Page drafts

## 1. `pg_course`

```yaml
sample: true
title: "Agentic Systems for Public Policy"
level: "Postgraduate"
facts:
  weeks: 13
  session_length: "3 hours (evening seminar)"
  format: "Blended seminar, policy studio, and applied capstone"
overview: >
  This postgraduate seminar examines how multi-agent AI systems can support
  policy analysis, public-service delivery, and civic oversight. Students move
  from institutional problem framing to building audited, human-in-the-loop
  agent workflows tailored to public-sector constraints. Throughout the term,
  participants test real-world trade-offs in reliability, governance, and
  accountability.
aims:
  - "Analyse where agentic AI workflows can improve public-sector research, coordination, and service delivery—and where they introduce unacceptable risk."
  - "Design auditable multi-agent architectures that respect legal, ethical, and institutional boundaries."
  - "Evaluate agent outputs using structured evidence standards, red-teaming, and human oversight protocols."
  - "Communicate technical trade-offs and governance recommendations clearly to senior policy stakeholders."
learning_outcomes:
  - "Formulate a policy or public-administration problem as a bounded, verifiable agentic workflow."
  - "Compare single-agent and multi-agent architectures for document synthesis, triage, and scenario analysis."
  - "Implement reproducible evaluation suites that test accuracy, robustness, and policy compliance."
  - "Assess privacy, fairness, and accountability risks in public-facing AI deployments."
  - "Design human-in-the-loop review and escalation procedures for high-stakes decisions."
  - "Present an audited prototype and governance brief to non-technical decision-makers."
schedule:
  - week: 1
    theme: "Policy work in the era of agentic AI"
  - week: 2
    theme: "Institutional problem framing and scope boundaries"
  - week: 3
    theme: "Evidence pipelines: retrieval, citation, and provenance"
  - week: 4
    theme: "Workflow decomposition and tool interfaces"
  - week: 5
    theme: "Evaluation design: rubrics, benchmarks, and failure modes"
  - week: 6
    theme: "Human-in-the-loop oversight and escalation design"
  - week: 7
    theme: "Mid-term architecture and risk review"
  - week: 8
    theme: "Multi-agent coordination for policy synthesis"
  - week: 9
    theme: "Privacy, data governance, and public-sector constraints"
  - week: 10
    theme: "Red-teaming, bias auditing, and stress testing"
  - week: 11
    theme: "Procurement, maintenance, and organisational adoption"
  - week: 12
    theme: "Capstone studio and stakeholder rehearsal"
  - week: 13
    theme: "Public policy showcase and governance briefing"
assessment_kinds:
  - "Seminar discussion and weekly policy memos"
  - "Individual workflow audit and evaluation report"
  - "Mid-term architecture and risk brief"
  - "Applied team capstone prototype and governance briefing"
```

## 2. `grants.yml`

```yaml
- sample: true
  title: "Auditable AI Agents for Municipal Service Triage"
  funder: "Sample Foundation for Civic AI"
  period: "2026–2028"
  role: "Principal Investigator"
  summary: "Develops open evaluation protocols and human-in-the-loop triage workflows so local public agencies can test AI agents for reliability and fairness before deployment."
  url: "#"

- sample: true
  title: "Community-Led Agentic Tools for Small Social Enterprises"
  funder: "Sample Regional Social Innovation Fund"
  period: "2025–2027"
  role: "Co-Investigator"
  summary: "Studies how small non-profits and one-person social enterprises adopt lightweight AI-agent workflows for outreach, reporting, and knowledge management."
  url: "#"

- sample: true
  title: "Curriculum Frameworks for Responsible Agentic Literacy"
  funder: "Sample Council for Higher Education Innovation"
  period: "2026–2027"
  role: "Lead Educator"
  summary: "Creates reusable lab guides, verification rubrics, and open case studies for teaching interdisciplinary students to build and audit AI-agent systems."
  url: "#"
```

## 3. `publications.yml`

```yaml
- sample: true
  authors: "Mei Lin Tan, Arjun Nair, and Hannah Lim"
  year: 2026
  title: "From Vague Social Problems to Verifiable Agent Specifications"
  venue: "Sample Journal of Agentic Social Science"
  type: "journal"
  summary: "Proposes a structured specification method that helps interdisciplinary teams turn community needs into testable AI-agent workflows."
  url: "#"

- sample: true
  authors: "Daniel Koh and Mei Lin Tan"
  year: 2026
  title: "When Not to Deploy an Agent: A Decision Rubric for Civic Organisations"
  venue: "Sample Working Papers in Digital Governance"
  type: "working paper"
  summary: "Outlines five practical criteria for deciding when deterministic tools or human processes outperform autonomous AI agents."
  url: "#"

- sample: true
  authors: "Siti Rahmah, Kevin Yeo, and Mei Lin Tan"
  year: 2025
  title: "Four-Case Testing for Student-Built Multi-Agent Projects"
  venue: "Sample Review of Computing Education"
  type: "journal"
  summary: "Evaluates a lightweight testing framework covering normal, known-error, rephrased, and out-of-scope inputs in classroom projects."
  url: "#"

- sample: true
  authors: "Mei Lin Tan and Priya Subramaniam"
  year: 2025
  title: "Small Teams, Real Services: Field Notes from AI-Native Micro-Organisations"
  venue: "Sample Institute for Future Work Reports"
  type: "report"
  summary: "Documents how three small community groups use modular agent workflows while keeping human accountability intact."
  url: "#"

- sample: true
  authors: "Lucas Chong, Nadia Osman, and Mei Lin Tan"
  year: 2026
  title: "Transparent Logging Patterns for Human-in-the-Loop Policy Assistants"
  venue: "Sample Symposium on Public-Interest AI"
  type: "working paper"
  summary: "Introduces readable audit trails that let non-technical reviewers trace sources, tool calls, and escalation points."
  url: "#"
```

## 4. `leader.yml`

```yaml
sample: true
name: "Dr Mei Lin Tan (sample)"
role: "Programme leader"
bio: >
  Dr Mei Lin Tan (sample) leads teaching and applied research on human-centred
  AI-agent systems for social and civic problems. Her work combines social
  science methods with practical software verification, helping interdisciplinary
  students and community partners turn everyday organisational challenges into
  transparent, accountable workflows. She focuses on accessible design, clear
  evidence standards, and knowing when AI should not be used.
photo: ""
photo_alt: ""
link: "#"
```

## 5. `partners.yml`

```yaml
- sample: true
  name: "Sample Civic Data Collective"
  type: "Non-profit research group"
  role: "Co-designs community problem briefs and reviews student prototypes for public-interest impact."

- sample: true
  name: "Sample Neighbourhood Care Network"
  type: "Community service organisation"
  role: "Provides real-world service-navigation scenarios and feedback on plain-language accessibility."

- sample: true
  name: "Sample Open Verification Lab"
  type: "Independent testing initiative"
  role: "Contributes open evaluation checklists and guest workshops on auditing AI-agent outputs."
```

## 6. Three community projects

### Project 1: Neighbourhood Repair Finder

```markdown
---
sample: true
title: "Neighbourhood Repair Finder"
authors:
  - "Amina Hassan (sample)"
  - "Benny Teo (sample)"
  - "Clara Wu (sample)"
cohort: "Sample cohort"
summary: "A lightweight agent workflow that matches household repair needs with local community repair cafés and verified parts guides."
consent:
  statement: "Sample consent statement for demonstration only."
  date: "2026-12-11"
---

### Overview
Neighbourhood Repair Finder helps residents decide whether a broken small appliance can be repaired locally before throwing it away.

### Problem
Many households discard fixable items because repair clinics have irregular hours, scattered schedules, and unclear eligibility rules.

### Agent architecture
The system uses three modular roles: a **collector** that parses community repair schedules into structured records, a **matcher** that maps a resident's item description to likely repair categories, and a **verifier** that checks safety flags and confirms dates before returning a plain-language response.

### Verification
We tested the workflow with four input sets: routine appliance queries, known-error cases with missing dates, rephrased colloquial descriptions, and out-of-scope requests involving high-voltage equipment. Out-of-scope queries always trigger a safe refusal and a referral to licensed technicians.

### Reflection
Building the verifier taught our team that clear refusal rules matter more than broad coverage when advising residents on physical repairs.
```

### Project 2: Plain-Language Grant Navigator

```markdown
---
sample: true
title: "Plain-Language Grant Navigator"
authors:
  - "Devon Lim (sample)"
  - "Farah Aziz (sample)"
  - "Gavin Ong (sample)"
cohort: "Sample cohort"
summary: "An auditable assistant that translates complex community grant guidelines into short eligibility checklists for small volunteer groups."
consent:
  statement: "Sample consent statement for demonstration only."
  date: "2026-12-11"
---

### Overview
Plain-Language Grant Navigator helps volunteer-run groups quickly understand whether a local micro-grant fits their project and what documents they need.

### Problem
Small community clubs often miss funding deadlines because eligibility rules are buried in long PDFs written in dense administrative language.

### Agent architecture
Our pipeline separates **document extraction** from **eligibility checking**. One agent extracts quoted criteria and deadlines into a structured table, a second drafts a plain-language checklist, and a third cross-checks every checklist item against an exact source paragraph.

### Verification
We evaluated the tool against normal grant calls, amended circulars with conflicting dates, rephrased volunteer questions, and out-of-scope legal or tax enquiries. Any unverified claim is flagged for manual review rather than shown as fact.

### Reflection
Quoting source passages alongside every summary line made volunteers far more willing to trust—and double-check—the output.
```

### Project 3: Multilingual Clinic Prep Helper

```markdown
---
sample: true
title: "Multilingual Clinic Prep Helper"
authors:
  - "Hui Min Ng (sample)"
  - "Imran Salleh (sample)"
  - "Jolene Tan (sample)"
cohort: "Sample cohort"
summary: "A non-clinical checklist agent that helps caregivers prepare questions and documents ahead of routine community clinic visits."
consent:
  statement: "Sample consent statement for demonstration only."
  date: "2026-12-11"
---

### Overview
Multilingual Clinic Prep Helper supports family caregivers in organising appointment notes, medication lists, and practical questions before a routine clinic visit.

### Problem
Caregivers juggling work and eldercare often forget key details during short appointments, especially when translating between family languages and clinic terminology.

### Agent architecture
A **intake agent** gathers non-sensitive visit goals, a **formatter** organises them into a printable one-page question sheet, and a **boundary checker** blocks medical advice or symptom diagnosis. No personal health records are stored.

### Verification
We ran structured tests covering normal appointment prep, incomplete medication notes, rephrased caregiver prompts, and out-of-scope requests asking for diagnoses or dosage changes. The boundary checker consistently redirected clinical questions to healthcare professionals.

### Reflection
Designing strict non-clinical boundaries showed us that a narrow, dependable helper is much safer and more useful than an open-ended chatbot.
```

## 7. `materials.yml`

```yaml
- sample: true
  cohort: "Sample cohort A"
  items:
    - sample: true
      title: "Week 1 Slides: Introduction to Agentic Workflows"
      type: "slides"
      url: "#"
    - sample: true
      title: "Lab Guide 1: Setting Up a Verifiable Agent Workbench"
      type: "lab guide"
      url: "#"
    - sample: true
      title: "Worked Case: Community Event Triage Assistant"
      type: "case"
      url: "#"
    - sample: true
      title: "Lab Guide 2: Four-Case Testing and Audit Logs"
      type: "lab guide"
      url: "#"

- sample: true
  cohort: "Sample cohort B"
  items:
    - sample: true
      title: "Week 1 Slides: Bottom-Up Social Problem Framing"
      type: "slides"
      url: "#"
    - sample: true
      title: "Lab Guide 1: From Vague Idea to Executable Specification"
      type: "lab guide"
      url: "#"
    - sample: true
      title: "Worked Case: Plain-Language Policy Summariser"
      type: "case"
      url: "#"
    - sample: true
      title: "Week 10 Slides: Multi-Agent Coordination and Escalation"
      type: "slides"
      url: "#"
```

## 8. About

```yaml
sample: true
team:
  - sample: true
    name: "Dr Mei Lin Tan (sample)"
    role: "Programme leader"
    bio: "Teaches agentic systems and social problem-solving, with a focus on verifiable workflows, plain-language communication, and responsible AI governance in community settings."
  - sample: true
    name: "Mr Arjun Nair (sample)"
    role: "Studio facilitator"
    bio: "Supports hands-on labs, student prototyping, and testing clinics, helping interdisciplinary teams turn early concepts into well-documented, reliable agent components."
licence: "Sample: licence to be confirmed"
```

---

# Sources

- `tasks/261211-sample-content/00-brief.md` — all structural requirements, word-count limits, and fictionalisation rules.
- `tasks/261211-site-content/inputs/course-facts-cc.md` — consulted for theme and tone only (plain-language, interdisciplinary, verification-focused); no real course facts were copied into the fictional PG course.

---

# Open questions

- `TODO(cc)`: Confirm whether `pg_course` and `About` YAML keys match the exact schema expected by Codex's Jekyll templates, or adjust field names during placement.
- `TODO(user)`: Replace all `sample: true` entries with real, cleared content (PG course details, grants, publications, leader bio/photo, partners, consented student projects, cohort materials, team bios, and licence) before public launch.

---

# Completion report

- **Files read:**
  - `AGY.md`
  - `tasks/261211-sample-content/00-brief.md`
  - `tasks/261211-site-content/inputs/course-facts-cc.md`
- **File written:**
  - `tasks/261211-sample-content/02-content-agy.md`
- **Uncertainties:**
  - Exact YAML key names for `pg_course` and `About` were not specified in `00-brief.md` beyond the listed fields; standard snake_case keys were used so Codex can map or paste them cleanly.
- **Decisions needed from Claude or the user:**
  - Review the fictionalised sample copy and confirm it is ready for Codex to place into the site for visual/structural review.
  - Supply real content and recorded student consent statements when ready to replace `sample: true` placeholders.
