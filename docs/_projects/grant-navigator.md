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
