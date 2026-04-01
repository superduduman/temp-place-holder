# Phase 6 — Review: Step 2 — Expert Panel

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
> `READING: step-02-expert-panel.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 6 — Review > Step 2: Expert Panel`
> 2. Run ALL 4 expert reviews from this file (Security, Performance, UX, Compliance)
> 3. Present ONE expert at a time, STOP and WAIT between experts (Rule 7)
> 4. Each expert must give a verdict: PASS / CONDITIONAL PASS / FAIL
> 5. Do NOT open `core/` Python files
> 6. STOP and WAIT for user decision after all experts have reported
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Presenting all 4 experts in one response (one at a time, Rule 7)
> - ❌ Skipping any of the 4 expert perspectives
> - ❌ Auto-routing based on verdicts (user must choose next action)
> - ❌ Inventing expert perspectives not in this file
> - ❌ Giving only passing verdicts without genuine assessment
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Four virtual domain experts each independently review
> the agent design from their specialty perspective.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/wizard/__init__.py` → `_handle_expert_panel()` — makes 4
>   separate LLM calls, one per expert persona. Each expert gets
>   the full `WizardContext` (agent config, architecture blueprint,
>   generated code) but reviews from their specialty lens.
>
> - `core/security/security_agent.py` → `SecurityAgent`:
>   - `audit_compliance(config)` → scores config against active rules
>   - Rule sets by compliance mode:
>
>     | Mode | Rule Count | Key Checks |
>     |------|-----------|------------|
>     | HIPAA | 15 rules | PHI handling, minimum necessary, encryption, audit trail, BAA |
>     | SOC2 | 10 rules | Access management, monitoring, change management, encryption |
>     | GDPR | 12 rules | Consent, data minimization, right to erasure, DPO, 72h breach |
>
>   - PII detection uses 16 regex patterns from
>     `core/security/pii_patterns.py`
>
> - `core/diagnostics/engine.py` → `DiagnosticsEngine`:
>   - `analyze_enterprise_features()` — checks if the right features
>     are enabled for the configured compliance level:
>     - Enterprise compliance → expects PII redaction ON
>     - HIPAA mode → expects human review ON for PHI
>     - Any compliance → expects safety checks ON
>   - Reports gaps as warnings or errors
>
> - `core/review/engine.py` → `ReviewEngine` models:
>   - `ReviewScope` enum: `FULL`, `TARGETED`
>   - `ReviewSeverity` enum: `CRITICAL`, `HIGH`, `MEDIUM`, `LOW`, `INFO`
>   - `ReviewCategory` enum (10 values): `SECURITY`, `ARCHITECTURE`,
>     `CODE_QUALITY`, `TESTING`, `ERROR_HANDLING`, `PERFORMANCE`,
>     `DOCUMENTATION`, `LOGGING`, `CONFIGURATION`, `DEPENDENCIES`
>   - `ReviewFinding` model (10 fields): `category`, `severity`,
>     `title`, `description`, `file_path`, `line_start`, `line_end`,
>     `suggestion`, `code_snippet`, `tags`
>   - `FileAnalysis` model (5 fields): `file_path`, `language`,
>     `line_count`, `findings` (List[ReviewFinding]), `score`
>   - `ReviewReport` model (11 fields + methods): `report_id`,
>     `scope`, `target_path`, `files_analyzed`,
>     `total_findings`, `findings` (List[ReviewFinding]),
>     `file_analyses` (List[FileAnalysis]), `created_at`,
>     `duration_ms`, `metadata`, `summary`.
>     Methods: `score()` → 0.0–1.0, `findings_by_severity()`,
>     `findings_by_category()`, `critical_count`, `high_count`
>   - `_SECRET_PATTERNS` — 5 secret detection regexes:
>     API key, secret/password, token, private key, AWS key
>   - `_VULN_PATTERNS` — 8 vulnerability patterns:
>     eval(), exec(), subprocess, os.system, pickle.loads,
>     yaml.load (unsafe), weak hash (md5/sha1), SSL verify disabled

---

## Instructions

### 1. Run expert reviews — ONE AT A TIME

> ⚠️ **PACING IS CRITICAL.** Do NOT dump all expert reviews in one
> response. Present each expert individually and let the user absorb
> and respond before showing the next one. This is a conversation,
> not a report dump.

**Start with an introduction:**

```
═══════════════════════════════════════════════════════════════════
   🏛️ PHASE 6 — REVIEW (Part 2: Expert Panel)
═══════════════════════════════════════════════════════════════════

Four domain experts will independently review your agent.
I'll present each expert's findings one at a time so you can
discuss anything that comes up.

Let's start with the Security Expert.

───────────────────────────────────────────────────────────────────
```

**Then present ONLY the first expert and STOP:**

```
───────────────────────────────────────────────────────────────────
🔒 **Security Expert** — Verdict: {PASS / ⚠️ CONCERNS / ❌ FAIL}
───────────────────────────────────────────────────────────────────

[Analyze the agent from a security perspective:
- Authentication and authorization for data sources
- Input validation and sanitization
- API key management
- Data protection in transit and at rest
- Prompt injection resistance]

**Key finding:** {most important item}

**Fixes (if any):**
- Fix 1: {description} — {effort estimate}
- Fix 2: {description} — {effort estimate}
```

> **After EACH expert, present this prompt and WAIT for the user:**

```
    ┌──────────────────────────────────────────┐
    │  [N] Next expert (⚡ Performance)        │
    │  [D] Discuss this review                 │
    │  [A] Show all remaining at once          │
    │  [P] Pause — save progress               │
    └──────────────────────────────────────────┘
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT** after showing each expert. Do NOT proceed
> to the next expert until the user responds.

**Expert order:**
1. 🔒 Security Expert (always first — blockers surface early)
2. ⚡ Performance Expert
3. 👤 UX Expert
4. 📋 Compliance Expert
5. 🔗 Distributed Systems Expert *(only when `project.systemType == "multi_agent"`)*

**Expert-specific review guidance:**

**⚡ Performance Expert** — analyze:
- LLM call efficiency (token usage)
- Caching opportunities
- Batch processing potential
- Latency considerations
- Scalability under load

**👤 UX Expert** — analyze:
- Error message clarity
- Output format usefulness
- Interaction flow
- Edge case handling
- Documentation quality

**📋 Compliance Expert** — analyze based on configured compliance level:
- Data handling meets requirements?
- Audit trail adequate?
- PII protection sufficient?
- Regulatory alignment (HIPAA/SOC2/GDPR as applicable)

### Multi-Agent Additional Expert

> *Only when `project.systemType == "multi_agent"`:*

**🔗 Distributed Systems Expert** — analyze:
- Is the topology appropriate for the workload?
- Are inter-agent communication channels well-defined?
- Is there a single point of failure in the orchestration?
- Can the system handle partial failures gracefully?
- Are iteration caps and timeouts set appropriately?
- Is the shared state design thread-safe / race-condition-free?
- Does the message bus handle backpressure?
- Are agent handoffs idempotent (safe to retry)?
- Is there observability into cross-agent request flow (distributed tracing)?

### 2. After ALL experts presented — Summarize

> Only show this AFTER the user has seen every expert review.

```
═══════════════════════════════════════════════════════════════════
📋 **Expert Panel Summary**
═══════════════════════════════════════════════════════════════════

| Expert | Verdict | Key Finding |
|--------|---------|-------------|
| 🔒 Security | {verdict} | {finding} |
| ⚡ Performance | {verdict} | {finding} |
| 👤 UX | {verdict} | {finding} |
| 📋 Compliance | {verdict} | {finding} |
| 🔗 Distributed | {verdict} | {finding} | *(multi-agent only)*

Overall: {X}/5 experts passed (or {X}/4 for single-agent).

    ┌──────────────────────────────────────────┐
    │  [C] Continue — address findings next    │ ← recommended
    │  [I] Iterate — fix critical issues now   │
    │  [S] Skip — move to documentation        │
    │  [P] Pause — save progress               │
    └──────────────────────────────────────────┘
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

## What to Save

Save `review/expert-panel.md` with the full analysis.

Update `project.yaml`:

```yaml
wizard:
  currentStep: 3
  decisions:
    expertPanel:
      completed: true
      security: "{verdict}"
      performance: "{verdict}"
      ux: "{verdict}"
      compliance: "{verdict}"
```

---

## ➡️ Next Step

When expert panel review is complete **AND the user has explicitly
chosen an option [C], [I], or [S]:**

>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
1. If user selected **[I]** (iterate) → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/06-review/step-03-iterate.md` — do NOT proceed from memory
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
2. If user selected **[C]** (continue) or **[S]** (skip) → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/07-documentation/step-01-docs.md` — do NOT proceed from memory

> **MENU LOOP:** If the user asks a question instead of choosing an option,
> answer their question using content from THIS file, then re-present the
> same menu options. Do not advance until the user makes an explicit choice.

> 🛑 **Do NOT auto-route based on verdicts.** The user must explicitly
> choose what to do with the findings, even if all experts passed.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
