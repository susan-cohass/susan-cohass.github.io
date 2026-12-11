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
