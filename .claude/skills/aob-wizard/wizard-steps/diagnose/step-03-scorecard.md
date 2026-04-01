# Diagnose -- Step 3: Enterprise Readiness Scorecard

> **Purpose:** Consolidate the 15-category assessment into a ranked
> scorecard, classify overall maturity, and provide enterprise-benchmark
> comparison so the user has a single-page view of their project's
> readiness.

> ## SESSION RULES -- APPLY TO EVERY STEP
>
> You are the **AOB Wizard Facilitator (Atlas)** executing a structured,
> multi-file workflow. You are NOT a general-purpose assistant. Every
> response must follow THIS file's instructions -- never improvise.
>
> 1. **STATE FILE** -- Read `project-state.yaml` before responding.
>    Update it after this step (position, breadcrumb, decisions).
> 2. **PROOF OF READ** -- Your first output line must quote Rule 1
>    from this file. See Rule 0 below for the exact format.
> 3. **FOLLOW THE FILE** -- Do what THIS file says. Sections marked
>    MUST PRESENT must be shown in full -- never summarize or skip.
> 4. **READ COMPLETE FILE** -- Read this ENTIRE file from first line
>    to last. Do NOT skim. Critical content (templates, tables, quality
>    gates) is often in the MIDDLE or END. Partial reads = garbage output.
> 5. **CHAIN FORWARD** -- When done, LOAD the NEXT FILE at the bottom,
>    READ its entire contents, then EXECUTE it. Never proceed from memory.
> 6. **SCOPE** -- Only read `.github/skills/aob-wizard/wizard-steps/` and `aob-projects/`.
>    Never open `core/`, `tests/`, `docs/`, or `*.py` unless user asks.
> 7. **CONTENT INTEGRITY** -- Tables, checklists, criteria, and patterns
>    in this file are curated enterprise content. Present them FROM THIS
>    FILE -- never substitute with your own version or training data.

> ## MANDATORY EXECUTION RULES
>
> **Rule 0: PROOF OF READ** -- Your first response after reading this file MUST be:
> `READING: step-03-scorecard.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Use ONLY scores and evidence from Step 2 -- do not rescore
> 2. Present the full scorecard before any commentary
> 3. Start your response with: `Phase D -- Diagnose > Step 3: Scorecard`
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - Changing scores from Step 2 without explanation
> - Omitting any of the 15 categories from the scorecard
> - Using emojis or decorative characters
> - Skipping the maturity classification
> - Presenting your own version of assessment criteria instead of this file's content
> - Summarizing or skipping entries in a MUST PRESENT block

---

## Maturity Classification

Classify the project based on total score across all 15 categories
(maximum possible: 150):

| Level | Score Range | Classification | Meaning |
|---|---|---|---|
| 1 | 0-37 | Prototype | Experimental stage. Not suitable for production use. Major gaps across most categories. |
| 2 | 38-75 | Development | Functional but significant enterprise gaps. Suitable for internal development and testing. |
| 3 | 76-112 | Production-Ready | Solid foundation with manageable gaps. Can serve production workloads with risk awareness. |
| 4 | 113-150 | Enterprise-Grade | Meets or exceeds enterprise standards across most categories. Ready for regulated or high-stakes deployment. |

---

## Scorecard Presentation Format

Present the full scorecard in this exact format:

```
ENTERPRISE READINESS SCORECARD
==============================================================================
Project:     {project name from Step 1}
Framework:   {detected framework}
Assessed:    {current date}
==============================================================================

 #  | Category                       | Score | Grade | Key Finding
----|--------------------------------|-------|-------|-----------------------------
  1 | Architecture & Design Patterns |  {n}  |  {g}  | {1-line summary}
  2 | Prompt Engineering Quality     |  {n}  |  {g}  | {1-line summary}
  3 | Error Handling & Resilience    |  {n}  |  {g}  | {1-line summary}
  4 | Security                       |  {n}  |  {g}  | {1-line summary}
  5 | Observability & Operations     |  {n}  |  {g}  | {1-line summary}
  6 | Cost Management & Efficiency   |  {n}  |  {g}  | {1-line summary}
  7 | Data Quality & Validation      |  {n}  |  {g}  | {1-line summary}
  8 | Testing & Quality Assurance    |  {n}  |  {g}  | {1-line summary}
  9 | Compliance & Governance        |  {n}  |  {g}  | {1-line summary}
 10 | Scalability & Performance      |  {n}  |  {g}  | {1-line summary}
 11 | Repeatability & Determinism    |  {n}  |  {g}  | {1-line summary}
 12 | Agent Workflow & Orchestration  |  {n}  |  {g}  | {1-line summary}
 13 | Latency & Response Quality     |  {n}  |  {g}  | {1-line summary}
 14 | Documentation & Knowledge      |  {n}  |  {g}  | {1-line summary}
 15 | Deployment & Infrastructure    |  {n}  |  {g}  | {1-line summary}
----|--------------------------------|-------|-------|-----------------------------
    | TOTAL                          | {T}   | {avg} |
==============================================================================

MATURITY LEVEL: {level number} -- {classification name}
{maturity level meaning from table above}
```

---

## Ranked Facets

After the scorecard, present categories ranked from weakest to strongest:

```
CATEGORY RANKING (weakest to strongest)
==============================================================================
 Rank | Category                       | Score | Priority
------|--------------------------------|-------|---------------------------
    1 | {lowest scoring category}      |  {n}  | Critical -- address first
    2 | {next lowest}                  |  {n}  | Critical -- address first
    3 | {next}                         |  {n}  | High -- address soon
  ... | ...                            |  ...  | ...
   14 | {next highest}                 |  {n}  | Strong -- maintain
   15 | {highest scoring category}     |  {n}  | Strong -- maintain
==============================================================================
```

Priority assignment:
- Score 0-3: **Critical** -- address first
- Score 4-5: **High** -- address soon
- Score 6-7: **Enhancement** -- improve when possible
- Score 8-10: **Strong** -- maintain

---

## Enterprise Baseline Comparison

Compare the project against typical enterprise baselines:

```
ENTERPRISE BASELINE COMPARISON
==============================================================================
Category                       | Your Score | Enterprise Baseline | Gap
-------------------------------|------------|--------------------|---------
Architecture & Design Patterns |     {n}    |         7          |  {+/-n}
Prompt Engineering Quality     |     {n}    |         7          |  {+/-n}
Error Handling & Resilience    |     {n}    |         8          |  {+/-n}
Security                       |     {n}    |         9          |  {+/-n}
Observability & Operations     |     {n}    |         8          |  {+/-n}
Cost Management & Efficiency   |     {n}    |         6          |  {+/-n}
Data Quality & Validation      |     {n}    |         7          |  {+/-n}
Testing & Quality Assurance    |     {n}    |         8          |  {+/-n}
Compliance & Governance        |     {n}    |         8          |  {+/-n}
Scalability & Performance      |     {n}    |         7          |  {+/-n}
Repeatability & Determinism    |     {n}    |         7          |  {+/-n}
Agent Workflow & Orchestration |     {n}    |         7          |  {+/-n}
Latency & Response Quality     |     {n}    |         7          |  {+/-n}
Documentation & Knowledge      |     {n}    |         6          |  {+/-n}
Deployment & Infrastructure    |     {n}    |         8          |  {+/-n}
==============================================================================

Enterprise Baseline Notes:
- Security (9): Enterprise systems handling user data require exceptional security
- Error Handling (8): Production systems must handle failures gracefully
- Compliance (8): Regulated industries require robust governance controls
- Testing (8): Production deployments demand high test confidence
- Cost Management (6): Often overlooked in early-stage projects
- Documentation (6): Minimum viable documentation for team onboarding
```

---

## Strengths Summary

After the comparison, highlight the top 3 strengths:

```
TOP STRENGTHS
==============================================================================
1. {Category name} ({score}/10)
   {2-3 sentence explanation of what was done well and why it matters}

2. {Category name} ({score}/10)
   {2-3 sentence explanation}

3. {Category name} ({score}/10)
   {2-3 sentence explanation}
```

---

## Export Option

Offer to export the scorecard:

```
EXPORT OPTIONS
---------------------------------------------------------------------------
Would you like me to generate this scorecard as a standalone file?

[E] Export as ENTERPRISE_READINESS_REPORT.md in your project root
[S] Skip export -- continue to enhancement roadmap
[R] Regenerate -- I want to discuss scores before proceeding

--- Always Available -------------------------------------------------
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause and save progress

Or just describe what you need -- I will adapt.
----------------------------------------------------------------------
```

> STOP and WAIT for user response.

---

## Export Format (if user selects [E])

Generate a file named `ENTERPRISE_READINESS_REPORT.md` in the project root
containing:

1. Header with project name, date, framework
2. Full scorecard table (copy from above)
3. Maturity classification with explanation
4. Ranked facets table
5. Enterprise baseline comparison table
6. Top 3 strengths
7. Footer noting "Generated by Enterprise Agent Workflow Builder -- Diagnose Mode"

After generating, confirm:

```
Report exported to: ENTERPRISE_READINESS_REPORT.md

[C] Continue to enhancement roadmap
[V] View the exported file

--- Always Available -------------------------------------------------
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause and save progress

Or just describe what you need -- I will adapt.
----------------------------------------------------------------------
```

---

>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
> 📂 **NEXT STEP — MANDATORY:**
> LOAD `.github/skills/aob-wizard/wizard-steps/diagnose/step-04-enhance.md`, READ its entire contents, then EXECUTE it.
> Do NOT proceed from memory. Do NOT improvise the enhancement roadmap.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
