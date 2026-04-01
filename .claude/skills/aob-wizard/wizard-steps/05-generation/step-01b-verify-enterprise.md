# Phase 5 — Generation Step 1b: Enterprise Compliance Verification

> **SESSION RULES** (apply to every response in this step):
> 1. **STATE FILE** -- Read `project-state.yaml` before responding.
>    Trust `current_position` over your own memory.
> 2. **PROOF OF READ** -- First output line when you load this file:
>    `READING: step-01b-verify-enterprise.md -- Rule 1: [quote Rule 1 below]`
> 3. **FOLLOW THE FILE** -- Do what THIS file says. Tables and criteria
>    in this file are curated enterprise content. Present them FROM THIS
>    file, never substitute your own version.
> 4. **READ COMPLETE FILE** -- Read from first line to last line.
>    Critical content is in the MIDDLE and END.
> 5. **CHAIN FORWARD** -- When done, LOAD the NEXT FILE at the bottom,
>    READ its entire contents, then EXECUTE it.
> 6. **SCOPE** -- Only read `.github/skills/aob-wizard/wizard-steps/` and `aob-projects/`.
>    Never open `core/`, `tests/`, `docs/`, or `*.py` unless user asks.

---

## MANDATORY EXECUTION RULES

> **Rule 0 (Proof of Read):** When you load this file, your FIRST output
> line MUST be:
> `READING: step-01b-verify-enterprise.md -- Rule 1: "Read project.yaml enterprise decisions and verify each one has corresponding implementation in the generated code"`
>
> **Rule 1:** Read project.yaml enterprise decisions and verify each one
> has corresponding implementation in the generated code.
>
> **Rule 2:** Every check MUST cite the specific file and line/method
> where the feature was found — or explicitly mark it MISSING.
>
> **Rule 3:** Produce a compliance traceability table that maps
> project.yaml decisions → generated code evidence → pass/fail.
>
> **Rule 4:** Do NOT skip this step or mark everything as passing
> without actually reading the generated files. "Looks good" without
> file evidence is a SYSTEM FAILURE.

---

> ❌ **SYSTEM FAILURE conditions** — avoid these at all costs:
> - ❌ Saying "all checks pass" without reading the generated files
> - ❌ Skipping the traceability table
> - ❌ Marking a feature as "present" without citing file + method name
> - ❌ Auto-advancing without presenting the compliance report to the user
> - ❌ Treating this as optional — it is MANDATORY for standard and enterprise

---

> **Purpose:** Verify that enterprise features configured during
> Architecture (step-03-enterprise.md) are actually implemented in the
> code generated during step-01-generate.md. This bridges the gap
> between "what was decided" and "what was built" — producing an
> auditable compliance traceability report.

---

## When to Run This Step

| `complianceLevel` | Action |
|---|---|
| `basic` | **SKIP** — tell user: "Basic compliance — no enterprise verification needed." Chain forward to step-02-shared-utils.md |
| `standard` | **RUN** — verify safety, cost tracking, retry, operational tooling |
| `enterprise` | **RUN** — verify ALL features in full depth |

If skipping, jump directly to the **➡️ Next Step** section at the bottom.

---

## Verification Process

### 1. Load Configured Decisions

Read `project.yaml` → `wizard.decisions.features` and build a checklist
of all features where `enabled: true`.

Also read:
- `wizard.decisions.complianceLevel`
- `wizard.decisions.complianceMode` (HIPAA/SOC2/GDPR/NONE)
- `wizard.decisions.promptQuality` (scores from step-02-prompt-quality.md)

### 2. Read Generated Code

Open and read the following generated files from `aob-projects/{project-name}/`:
- Main agent file (`agent.py` or `{agent_name}.py`)
- Tools file (`tools.py`)
- Config file (`config.yaml`)
- Test file (`test_{agent_name}.py`)
- System prompt (either in agent.py or config.yaml)
- For multi-agent: orchestrator/coordinator + each sub-agent's `agent.py`

> **CRITICAL:** You MUST actually read these files using your file-reading
> tool. Do NOT rely on memory of what you generated. The whole point of
> this step is independent verification.

### 3. Run Verification Checks

For each enabled feature, search the generated code for the required
implementation evidence. Use the verification matrix below.

---

## Enterprise Verification Matrix

> **MUST PRESENT** — show this table with results filled in.

### Safety & Security Checks

| # | Check | project.yaml Path | Required Evidence in Generated Code | Pass Criteria |
|---|-------|--------------------|-------------------------------------|---------------|
| S1 | Safety monitor exists | `features.safetyMonitor.enabled` | Method `_safety_check()` or equivalent in agent.py | Method exists with regex pattern matching |
| S2 | Injection pattern count | `features.safetyMonitor.strictness` | Count regex patterns in safety_check method | strict: ≥17, normal: ≥10, lenient: ≥7 |
| S3 | Exfiltration detection | `features.safetyMonitor.enabled` | Exfiltration patterns (URL, markdown image, data: URI) in safety_check | At least 3 exfiltration-class patterns |
| S4 | Dangerous tool blocking | `features.safetyMonitor.blockedTools` | Blocked tools list matches project.yaml list | Lists match |
| S5 | Input delimiters | adversarial config | System prompt uses `####` or XML tag delimiters for user input | Delimiter pattern present |
| S6 | Anti-exfiltration instruction | adversarial config | System prompt contains explicit "do not embed data in URLs/images" | Instruction present in system prompt |
| S7 | PII redaction method | `features.piiRedaction.enabled` | Method `_redact_pii()` in agent.py | Method exists |
| S8 | PII pattern coverage | `features.piiRedaction.categories` | Count PII regex patterns vs. configured categories | Each category has ≥1 pattern |
| S9 | PII action matches | `features.piiRedaction.action` | Redaction behavior matches (redact/block/log) | Logic matches config |

### Enterprise Feature Checks

| # | Check | project.yaml Path | Required Evidence in Generated Code | Pass Criteria |
|---|-------|--------------------|-------------------------------------|---------------|
| E1 | Cost tracking wired | `features.costTracking.enabled` | `CostTracker` import + `.record()` call in execute pipeline | Import + call site exist |
| E2 | Budget alert threshold | `features.costTracking.alertThresholdPct` | Alert threshold value matches project.yaml | Values match |
| E3 | Human review gate | `features.humanReview.enabled` | Method `_human_review_gate()` or equivalent | Method exists with trigger check |
| E4 | Review triggers match | `features.humanReview.triggers` | Trigger list in code matches project.yaml | Lists match |
| E5 | Retry logic | `features.retry.enabled` | Retry with backoff in tool calls or execute method | Retry loop with configurable attempts |
| E6 | Retry escalation | `features.retry.escalationThreshold` | Model upgrade or human escalation after N failures | Escalation path exists |
| E7 | Output classification | `features.outputGovernance.enabled` | Method `_classify_output()` or output type tagging | Method or enum exists |
| E8 | Prompt governance | `features.promptGovernance.enabled` | SHA-256 hash or version ID in prompt metadata | Hash/version present |
| E9 | Memory store | `features.memory.enabled` | Memory import or session state persistence | Memory mechanism present |

### Operational Checks

| # | Check | project.yaml Path | Required Evidence in Generated Code | Pass Criteria |
|---|-------|--------------------|-------------------------------------|---------------|
| O1 | Structured logging | `features.operationalTooling.structuredLogging` | JSON/structured log format in agent | Structured log calls present |
| O2 | Execution tracing | `features.operationalTooling.tracing` | Trace span creation in execute method | Trace begin/end present |
| O3 | Health check | `features.operationalTooling.healthCheck` | Health endpoint or CLI check | Health mechanism present |
| O4 | Alerting rules | `features.operationalTooling.alerting` | Alert threshold or notification logic | Alert configuration present |

### Prompt Quality Checks

| # | Check | Source | Required Evidence in System Prompt | Pass Criteria |
|---|-------|--------|------------------------------------|---------------|
| P1 | 4-element structure | step-02-prompt-quality.md | Instruction + Context + Input Data + Output Indicator | All 4 identifiable |
| P2 | Defensive instructions | step-01-config.md §2c | Anti-injection AND anti-exfiltration text | Both present |
| P3 | Output format spec | step-02-prompt-quality.md | Explicit output schema, JSON structure, or format instruction | Format specified |
| P4 | Factuality grounding | step-01-config.md §2d | Grounding instruction OR "N/A" for creative tasks | Present or justified N/A |
| P5 | Refusal example | step-01-config.md §2d | At least 1 few-shot refusal example (if few-shot configured) | Present or no few-shot |
| P6 | Bias mitigation | step-01-config.md §2d | Bias instruction in system prompt | Present or explicitly declined |

### Compliance-Specific Checks (if `complianceMode` ≠ NONE)

| # | Check | Compliance | Required Evidence | Pass Criteria |
|---|-------|------------|-------------------|---------------|
| C1 | Audit trail | HIPAA/SOC2 | All LLM calls logged with timestamp, user, input hash | Logging in execute pipeline |
| C2 | Data minimization | GDPR | Only necessary data passed to LLM | No bulk data dump in prompt |
| C3 | Access control | SOC2 | Auth/role check before agent execution | Auth gate or config flag |
| C4 | Encryption at rest | HIPAA | Sensitive data files use encryption or note requirement | Config or doc reference |
| C5 | Consent tracking | GDPR | Data processing consent mechanism | Consent flag or gate |
| C6 | PHI handling | HIPAA | PHI explicitly identified and redacted | PII categories include healthcare |

---

## 4. Generate Compliance Report

> **MUST PRESENT** — show this report with actual results.

```
╔══════════════════════════════════════════════════════════════════╗
║  📋 ENTERPRISE COMPLIANCE VERIFICATION REPORT                  ║
║  Project: {project-name}                                        ║
║  Compliance Level: {complianceLevel}                            ║
║  Compliance Mode: {complianceMode}                              ║
║  Verified: {ISO date}                                           ║
╠══════════════════════════════════════════════════════════════════╣

  SAFETY & SECURITY
  ─────────────────
  S1  Safety monitor ............... {✅ PASS | ❌ FAIL} — {file}:{method}
  S2  Injection patterns ({N}/17) .. {✅ PASS | ❌ FAIL} — {file}:{method}
  S3  Exfiltration detection ....... {✅ PASS | ❌ FAIL} — {file}:{method}
  S4  Dangerous tool blocking ...... {✅ PASS | ❌ FAIL} — {file}:{method}
  S5  Input delimiters ............. {✅ PASS | ❌ FAIL} — {file}
  S6  Anti-exfiltration inst ....... {✅ PASS | ❌ FAIL} — {file}
  S7  PII redaction method ......... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}:{method}
  S8  PII pattern coverage ({N}) .. {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  S9  PII action match ............ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}

  ENTERPRISE FEATURES
  ───────────────────
  E1  Cost tracking wired ......... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}:{call site}
  E2  Budget alert threshold ...... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  E3  Human review gate ........... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}:{method}
  E4  Review triggers match ....... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  E5  Retry logic ................. {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}:{method}
  E6  Retry escalation ............ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  E7  Output classification ....... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}:{method}
  E8  Prompt governance ........... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  E9  Memory store ................ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}

  OPERATIONAL
  ───────────
  O1  Structured logging .......... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  O2  Execution tracing ........... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  O3  Health check ................ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  O4  Alerting rules .............. {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}

  PROMPT QUALITY
  ──────────────
  P1  4-element structure ......... {✅ PASS | ❌ FAIL} — {file}
  P2  Defensive instructions ...... {✅ PASS | ❌ FAIL} — {file}
  P3  Output format spec .......... {✅ PASS | ❌ FAIL} — {file}
  P4  Factuality grounding ........ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  P5  Refusal example ............. {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  P6  Bias mitigation ............. {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}

  {If complianceMode ≠ NONE:}
  COMPLIANCE ({complianceMode})
  ────────────────────────────
  C1  Audit trail ................. {✅ PASS | ❌ FAIL} — {file}
  C2  Data minimization ........... {✅ PASS | ❌ FAIL} — {file}
  C3  Access control .............. {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  C4  Encryption at rest .......... {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  C5  Consent tracking ............ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}
  C6  PHI handling ................ {✅ PASS | ❌ FAIL | ⏭ N/A} — {file}

  ════════════════════════════════════════════════════════════════
  SUMMARY: {passed}/{total} checks passed, {failed} failed, {na} N/A

  {If all pass:}
  ✅ VERDICT: Enterprise compliance VERIFIED.
     All configured features have traceable implementation evidence.

  {If any fail:}
  ⚠️ VERDICT: {N} compliance gaps found. See remediation below.

╚══════════════════════════════════════════════════════════════════╝
```

---

## 5. Remediation (if failures found)

For each ❌ FAIL item:

1. **Explain** what's missing and why it matters
2. **Show** the specific code fix needed (cite the template pattern)
3. **Apply** the fix to the generated file
4. **Re-verify** that specific check
5. **Update** the report line from ❌ to ✅

After all fixes:

```
🔧 Remediation complete.
   Fixed {N} compliance gaps:
   {list each fixed item with before/after}

   Re-running verification...
   ✅ All {total} checks now pass.
```

---

## 6. Save Verification Results

Update `project.yaml`:

```yaml
wizard:
  decisions:
    enterpriseVerification:
      verifiedAt: "{ISO date}"
      complianceLevel: "{basic | standard | enterprise}"
      complianceMode: "{HIPAA | SOC2 | GDPR | NONE}"
      totalChecks: {N}
      passed: {N}
      failed: {N}
      notApplicable: {N}
      remediationsApplied: {N}
      verdict: "{VERIFIED | VERIFIED_WITH_REMEDIATIONS | FAILED}"
      checks:
        S1_safety_monitor: "{PASS | FAIL | N/A}"
        S2_injection_patterns: "{PASS | FAIL | N/A}"
        S3_exfiltration: "{PASS | FAIL | N/A}"
        S4_blocked_tools: "{PASS | FAIL | N/A}"
        S5_input_delimiters: "{PASS | FAIL | N/A}"
        S6_anti_exfiltration: "{PASS | FAIL | N/A}"
        S7_pii_method: "{PASS | FAIL | N/A}"
        S8_pii_coverage: "{PASS | FAIL | N/A}"
        S9_pii_action: "{PASS | FAIL | N/A}"
        E1_cost_tracking: "{PASS | FAIL | N/A}"
        E2_budget_alert: "{PASS | FAIL | N/A}"
        E3_human_review: "{PASS | FAIL | N/A}"
        E4_review_triggers: "{PASS | FAIL | N/A}"
        E5_retry_logic: "{PASS | FAIL | N/A}"
        E6_retry_escalation: "{PASS | FAIL | N/A}"
        E7_output_classification: "{PASS | FAIL | N/A}"
        E8_prompt_governance: "{PASS | FAIL | N/A}"
        E9_memory_store: "{PASS | FAIL | N/A}"
        O1_structured_logging: "{PASS | FAIL | N/A}"
        O2_execution_tracing: "{PASS | FAIL | N/A}"
        O3_health_check: "{PASS | FAIL | N/A}"
        O4_alerting: "{PASS | FAIL | N/A}"
        P1_four_elements: "{PASS | FAIL | N/A}"
        P2_defensive_instructions: "{PASS | FAIL | N/A}"
        P3_output_format: "{PASS | FAIL | N/A}"
        P4_factuality: "{PASS | FAIL | N/A}"
        P5_refusal_example: "{PASS | FAIL | N/A}"
        P6_bias_mitigation: "{PASS | FAIL | N/A}"
        C1_audit_trail: "{PASS | FAIL | N/A}"
        C2_data_minimization: "{PASS | FAIL | N/A}"
        C3_access_control: "{PASS | FAIL | N/A}"
        C4_encryption: "{PASS | FAIL | N/A}"
        C5_consent: "{PASS | FAIL | N/A}"
        C6_phi_handling: "{PASS | FAIL | N/A}"
```

---

## ➡️ Next Step

> **Progress: Phase 5 of 10 — Generation Step 1b complete.**
> █████████░ 50% — Discovery ✓ → Ideation ✓ → Architecture ✓ → Design ✓ → Generation (1/2) → **Verified** → Shared Utils

> 🛑 **STOP and WAIT.** Present the compliance report and ask:
> `"Enterprise compliance verification complete. {passed}/{total} checks passed.
> [C] Continue to shared utilities  [R] Re-run verification
> [E] I want to edit some generated code first"`  [P] Pause

Only after the user explicitly confirms with **[C]**:

1. Update `project.yaml` → `phase: 5, step: 2, status: shared_utils`
2. Tell the user: *"Compliance verified. Let's add shared utility modules."*
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
3. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/05-generation/step-02-shared-utils.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise shared utils generation.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
