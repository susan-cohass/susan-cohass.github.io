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
