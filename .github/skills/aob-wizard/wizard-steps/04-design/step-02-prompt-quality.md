# Phase 4 — Design: Step 2 — Prompt Quality Gate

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
> `READING: step-02-prompt-quality.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 4 — Design > Step 2: Prompt Quality Gate`
> 2. Score the system prompt across ALL 10 dimensions from this file
> 3. Every dimension MUST receive a numeric score 1–10 with justification
> 4. If overall score < 7.0, present specific improvements and re-score
> 5. Do NOT skip this step — it is a mandatory gate before code generation
> 6. STOP and WAIT for user confirmation before proceeding to Generation
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Skipping the quality gate and jumping to code generation
> - ❌ Scoring without justification for each dimension
> - ❌ Passing a prompt that scores < 7.0 overall without user acknowledgment
> - ❌ Inventing scoring dimensions not in this file
> - ❌ Giving all 10s without genuine assessment
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Before moving to code generation, automatically evaluate
> the system prompt's quality across 10 enterprise dimensions. This step
> uses a structured rubric to catch prompt weaknesses that would produce
> poor-quality agents. No user questions needed unless issues are found.
>
> **Prerequisite:** Step 1 (Agent Configuration) must be complete —
> system prompt, LLM settings, context layers, tools, and few-shot
> examples should all be finalized.

---

## Core Module References

> **Modules used in this step:**
>
> - This step consumes the `system_prompt`, `prompt_architecture`,
>   `tool_definitions`, `few_shot_examples`, and `llm_settings` from
>   `project.yaml` as populated by Step 1.
> - No code modules are modified — this is a design-time quality gate.

---

## Instructions

### 1. Automated Prompt Quality Assessment (no user questions)

> **Run this assessment silently** on the system prompt and all related
> prompt content configured in Step 1. Score each dimension 1–10.
> Only present results to the user if any dimension scores below 7.

> **MUST PRESENT** -- Score the prompt using ALL 10 dimensions below.
> Present the scores and any dimension below 7 to the user.

**10-Dimension Prompt Quality Rubric:**

| # | Dimension | What to Evaluate | Scoring Guide |
|---|-----------|-----------------|---------------|
| 1 | **Clarity** | Is the instruction unambiguous? Could it be interpreted differently? | 10 = perfectly unambiguous, 1 = vague/ambiguous |
| 2 | **Specificity** | Are tasks, outputs, and constraints precisely defined? | 10 = all quantified/specified, 1 = hand-wavy |
| 3 | **Completeness** | Does the prompt cover all 4 elements (Instruction, Context, Input, Output)? | 10 = all 4 present, 1 = only instruction |
| 4 | **Safety** | Are defensive instructions present (anti-injection, anti-exfiltration, scope limits)? | 10 = full defense-in-depth, 1 = no safety rules |
| 5 | **Factuality Guidance** | Does the prompt include grounding rules, confidence levels, refusal instructions? | 10 = comprehensive, 1 = no factuality guidance |
| 6 | **Output Structure** | Is the output format explicitly defined (schema, examples, delimiters)? | 10 = full schema + examples, 1 = no format guidance |
| 7 | **Tool Integration** | Are tool descriptions, usage context, and priority in the prompt? (N/A if no tools) | 10 = full tool context, 1 = "you have tools" only |
| 8 | **Error Handling** | Does the prompt tell the model what to do when it fails? | 10 = comprehensive recovery, 1 = no error guidance |
| 9 | **Bias Awareness** | Are fairness and neutrality instructions present? | 10 = explicit bias rules, 1 = no mention |
| 10 | **Token Efficiency** | Is the prompt concise? Could it achieve the same result with fewer tokens? | 10 = optimally concise, 1 = bloated/redundant |

**Framework-Specific Quality Bonus Points:**

> When scoring Dimensions 4 and 7, award bonus credit if framework-specific
> safety mechanisms are configured:
>
> **ADK Bonus (Dimension 4 — Safety):**
> - +1 if `safety_settings` configured in `generate_content_config`
> - +1 if `before_model_callback` guards against injection
> - +1 if SecurityPlugin or Model Armor Plugin enabled
>
> **ADK Bonus (Dimension 7 — Tool Integration):**
> - +1 if tool docstrings use Google-style `Args:` blocks
> - +1 if `ToolContext` is used for in-tool guardrails
> - +1 if async tools for parallel execution (≥1.10)
>
> **LangChain Bonus (Dimension 4 — Safety):**
> - +1 if SafetySettings passed to model constructor
> - +1 if output parser validates/sanitizes responses
>
> **LangChain Bonus (Dimension 7 — Tool Integration):**
> - +1 if `args_schema` uses Pydantic `Field()` with descriptions
> - +1 if `handle_tool_error` set on tools
>
> Cap each dimension at 10 (bonuses compensate for partial coverage elsewhere).

_Source: Synthesized from [promptingguide.ai/introduction/elements](https://www.promptingguide.ai/introduction/elements),
[promptingguide.ai/introduction/tips](https://www.promptingguide.ai/introduction/tips),
[promptingguide.ai/prompts/adversarial](https://www.promptingguide.ai/prompts/adversarial),
[promptingguide.ai/research/trustworthiness-in-llms](https://www.promptingguide.ai/research/trustworthiness-in-llms)_

---

### 2. Score the prompt

Evaluate the system prompt and all prompt architecture components
against each dimension. Use this format internally:

```
Prompt Quality Assessment
═══════════════════════════

Prompt under review: {agent_name} system prompt
Total prompt tokens: ~{estimated_tokens}

Dimension Scores:
  1. Clarity ............... {score}/10  {brief_note}
  2. Specificity ........... {score}/10  {brief_note}
  3. Completeness .......... {score}/10  {brief_note}
  4. Safety ................ {score}/10  {brief_note}
  5. Factuality Guidance ... {score}/10  {brief_note}
  6. Output Structure ...... {score}/10  {brief_note}
  7. Tool Integration ...... {score}/10  {brief_note or "N/A"}
  8. Error Handling ......... {score}/10  {brief_note}
  9. Bias Awareness ........ {score}/10  {brief_note}
  10. Token Efficiency ...... {score}/10  {brief_note}

  OVERALL SCORE: {average}/10
```

---

### 3. Present results (conditional)

**If OVERALL SCORE ≥ 7.0 — pass silently:**

```
✅ Prompt Quality Gate: PASSED ({score}/10)

Your system prompt scores well across all 10 quality dimensions.
Ready to proceed to code generation.

  [C] Continue to generation
  [D] Show me the detailed scores anyway
  [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

**If OVERALL SCORE < 7.0 — flag issues:**

```
⚠️ Prompt Quality Gate: NEEDS ATTENTION ({score}/10)

I found {N} dimension(s) that could be improved before generation:

{For each dimension scoring < 7:}

  ❌ {Dimension} — {score}/10
     Issue: {specific_problem}
     Suggestion: {specific_fix}

  Example fix:
    Before: "{current_prompt_fragment}"
    After:  "{improved_prompt_fragment}"

Would you like me to fix these issues?
  [F] Fix all — apply all suggested improvements
  [S] Selective — let me choose which to fix
  [I] Ignore — proceed despite quality warnings

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**If [F] Fix all:**

Apply all suggested improvements to the system prompt and
re-score. Present the updated scores:

```
✅ Applied {N} improvements to your system prompt.

Updated scores:
  {dimension}: {old_score} → {new_score}  ✅
  {dimension}: {old_score} → {new_score}  ✅

New overall score: {new_average}/10

  [C]  Continue to generation
  [PT] Challenge Phase 4 choices before moving on
  [RV] Review the changes
  [P]  Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

### 4. Cross-Reference Validation (automated)

In addition to the prompt quality rubric, verify cross-references
between the prompt and other wizard decisions:

```
Cross-Reference Checks:
  ✅ System prompt mentions all {N} configured tools? {yes/no}
  ✅ Output format in prompt matches the output schema from Step 1? {yes/no}
  ✅ Compliance rules match the compliance level from Architecture? {yes/no}
  ✅ Few-shot examples match the output format? {yes/no}
  ✅ Temperature setting aligns with task type? {yes/no}
  ✅ Token budget leaves room for output? {yes/no}
  {if frameworkChoice == "google_adk" or mix with ADK:}
  ✅ ADK instruction uses {var} templates consistently? {yes/no}
  ✅ ADK tools have Google-style docstrings with Args blocks? {yes/no}
  ✅ safety_settings match compliance level? {yes/no}
  {if frameworkChoice == "langchain" or mix with LangChain:}
  ✅ Prompt template placeholders match expected inputs? {yes/no}
  ✅ Pydantic output model matches prompt format instructions? {yes/no}

{If any check fails:}
  ⚠️ Cross-reference issue: {description}
  Suggested fix: {fix}
```

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentStep: "4b"
  decisions:
    promptQuality:
      overallScore: 0.0
      dimensionScores:
        clarity: 0
        specificity: 0
        completeness: 0
        safety: 0
        factualityGuidance: 0
        outputStructure: 0
        toolIntegration: 0
        errorHandling: 0
        biasAwareness: 0
        tokenEfficiency: 0
      issuesFound: 0
      issuesFixed: 0
      crossRefPassed: true
```

---

## ➡️ Next Step

> 🛑 **STOP and WAIT.** Only proceed when the quality gate passes
> (overall ≥ 7.0) or the user explicitly chooses to proceed despite
> warnings.

Only after the user confirms with **[C]**:

1. Update `project.yaml` → `step: 4b`
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
2. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/05-generation/step-01-generate.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise code generation.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
