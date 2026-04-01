# Phase 3 — Architecture: Step 4 — Input Validation & Rate Limiting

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
> `READING: step-04-input-validation.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 3 — Architecture > Step 4: Input Validation`
> 2. Present the 4 input validation settings from this file
> 3. Explain each setting with defaults and trade-offs
> 4. Do NOT open `core/` Python files — trust the module references below
> 5. STOP and WAIT for user confirmation of validation config
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Skipping input validation entirely
> - ❌ Using different defaults than specified in this file
> - ❌ Opening `core/agents/base_agent.py` or `core/exceptions.py`
> - ❌ Moving to support agents before validation is confirmed
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Configure how the agent validates, sanitizes, and
> rate-limits incoming requests. These settings protect against
> oversized inputs, abuse, and duplicate requests.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/config.py` → `Settings` input validation fields:
>
>   | Setting | Type | Default | What It Controls |
>   |---------|------|---------|------------------|
>   | `max_input_chars` | int | `50000` (0=unlimited) | Maximum input text length |
>   | `max_output_chars` | int | `100000` (0=unlimited) | Maximum output text length |
>   | `input_rate_limit` | int | `0` (0=disabled) | Max requests per minute per user |
>   | `input_dedup_window_seconds` | int | `0` (0=disabled) | Reject duplicate inputs within N seconds |
>
> - `core/agents/base_agent.py` → `BaseAgent._validate_input_limits()`:
>   - Called automatically in the `run()` pipeline (Step 4: INPUT_PROCESSING)
>   - Checks input length against `max_input_chars`
>   - If exceeded, raises `InputValidationError` (AOB-001) with
>     descriptive message including the limit and actual length
>   - Error code: `AOB-001` from `core/exceptions.py`
>
> - `core/exceptions.py` → Exception hierarchy:
>   - `InputValidationError(AOBError)` — code `AOB-001`
>   - `OutputValidationError(AOBError)` — code `AOB-002`
>   - `RateLimitError(AOBError)` — code `AOB-004`
>   - All exceptions include `error_code`, `message`, and optional
>     `details` dict for structured error reporting
>
> - `core/governance/safety_monitor.py` → `SafetyMonitor`:
>   - `full_safety_check(text)` runs BEFORE input validation
>   - Catches prompt injection, exfiltration, and dangerous args
>   - Input validation adds LENGTH and RATE checks on top of
>     safety checks
>
> 💡 **ADK Tip:** If you're using Google ADK, it provides built-in safety
> filters (harm categories, blocked thresholds) at the model API level.
> AOB's `SafetyMonitor` + input validation layer adds application-level
> checks (prompt injection, exfiltration, size limits) on top of ADK's
> model-level filters — giving you layered defense. See also PATTERN-050
> (Model Armor Safety Pipeline) for GCP Model Armor integration.

---

## Instructions

### 1. Input size limits

```
Let's configure input validation — how your agent handles
oversized or abusive requests.

📏 **Maximum Input Length**

How long can user inputs be? This prevents oversized payloads
from consuming excessive tokens and cost.

Current default: 50,000 characters (~12,500 tokens)

  [1] 10,000 chars (~2,500 tokens) — short inputs only
      Best for: Chat agents, simple Q&A, commands
  [2] 50,000 chars (~12,500 tokens) — normal (default)
      Best for: Document analysis, email processing
  [3] 200,000 chars (~50,000 tokens) — long documents
      Best for: Report generation, large file analysis
  [4] Unlimited (0) — no length restriction
      ⚠️ Not recommended for production (cost/abuse risk)
  [5] Custom: ___ characters

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

```
📏 **Maximum Output Length**

How long should agent responses be? This prevents runaway
generation from consuming excessive tokens.

Current default: 100,000 characters (~25,000 tokens)

  [1] 10,000 chars — concise responses only
  [2] 50,000 chars — moderate length
  [3] 100,000 chars — normal (default)
  [4] Unlimited (0) — no restriction
  [5] Custom: ___ characters

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 2. Rate limiting

```
⏱️ **Rate Limiting**

Limit how many requests a single user can make per minute.
Prevents abuse and controls costs in multi-user deployments.

  [1] 5 requests/minute — strict (public-facing agents)
  [2] 20 requests/minute — moderate (internal teams)
  [3] 60 requests/minute — permissive (trusted users)
  [4] Disabled (0) — no rate limit (default)
      Best for: Single-user, internal tools
  [5] Custom: ___ requests/minute

Note: Rate limiting uses the `user_id` from ExecutionContext.
If your agent doesn't track users, rate limiting applies globally.

💡 Vertex AI Tip: Vertex AI enforces API-level quotas and rate
limits per GCP project. AOB's rate limiter operates at the
application level (per user) and complements Vertex AI's
project-level quotas. Consider your project quota when
setting per-user limits to avoid unexpected 429 errors.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 3. Deduplication

```
🔄 **Request Deduplication**

Reject duplicate requests within a time window. Prevents
accidental double-submissions and retry storms.

  [1] 5 seconds — catch rapid double-clicks
  [2] 30 seconds — catch accidental resubmissions
  [3] 60 seconds — stricter dedup window
  [4] Disabled (0) — no dedup (default)
  [5] Custom: ___ seconds

How it works: If the same input text arrives from the same user
within the window, the agent returns a RateLimitError (AOB-004)
instead of processing the duplicate request.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 3b. Content-Aware Input Filtering

> **Enterprise Enhancement:** Beyond length and rate limits, enterprise
> agents should perform content-level analysis on incoming requests.
> This catches adversarial inputs that pass length checks but contain
> malicious patterns.
>
> _Source: [promptingguide.ai/prompts/adversarial](https://www.promptingguide.ai/prompts/adversarial),
> [promptingguide.ai/risks/adversarial](https://www.promptingguide.ai/risks/adversarial)_

```
🛡️ **Content-Aware Input Filtering**

Should the agent analyze input CONTENT (not just length) before
processing? This adds a pre-flight content scan that catches:

  ✅ Prompt injection attempts (17 known attack patterns)
  ✅ Encoded payloads (base64, URL encoding, unicode tricks)
  ✅ Excessive special characters (may indicate code injection)
  ✅ Language mismatch (input in unexpected language)
  ✅ Topic drift detection (input unrelated to agent's purpose)

  [E] Enterprise — enable all content filters (recommended)
  [S] Standard — injection detection only
  [B] Basic — length + rate limits only (no content filtering)

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**If [E] Enterprise content filtering selected:**

```
Content filter configuration:

  📝 Encoding detection — reject base64/URL-encoded payloads?
     [Y] Yes — reject encoded content (recommended)
     [A] Allow but decode and re-scan
     [N] No — allow encoded content

  🌐 Language enforcement — restrict input to expected language(s)?
     [Y] Yes — which language(s)? ___
     [N] No — accept any language

  🎯 Topic enforcement — reject off-topic inputs?
     [Y] Yes — use the agent's description to detect topic drift
     [N] No — accept any topic
     Note: Topic enforcement uses an LLM call (~50 tokens) per request.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 3c. Validation Gates (Pipeline / Multi-Step Topologies)

> **Enterprise Enhancement:** For agents using Prompt Chaining, Pipeline
> topology, or any multi-step workflow, add validation gates between
> critical steps to catch errors early and prevent error propagation.
>
> _Source: [promptingguide.ai/techniques/prompt_chaining](https://www.promptingguide.ai/techniques/prompt_chaining)_

```
🛠️ **Inter-Step Validation Gates**

Your agent uses a multi-step workflow. Should we add validation
gates between steps to catch issues before they propagate?

  What a validation gate does:
  ─ Checks the output of Step N before feeding it to Step N+1
  ─ Verifies: schema correctness, required fields, value ranges
  ─ Optionally: LLM-as-Judge quality check (adds ~100ms latency)
  ─ On failure: retry Step N, or halt with a clear error

  [E] Enterprise — validation gate after every step (recommended)
  [C] Critical only — gates at key transition points
  [N] None — no inter-step validation

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**If [E] or [C] selected:**

```
Validation gate configuration:

  Gate type:
    [S] Schema-only — check output keys, types, required fields
    [Q] Schema + Quality — add LLM-as-Judge to assess output quality
    [H] Schema + Human — add human review gate at critical points

  On validation failure:
    [RT] Retry — re-run the failing step (up to 3 attempts)
    [H]  Halt — stop the pipeline and report the error
    [S]  Skip — continue with a warning (not recommended)
    [F]  Fallback — use a fallback output and continue

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**LLM-as-Judge Gate (if [Q] selected):**

The LLM-as-Judge pattern uses a second LLM call to evaluate the
primary output against quality criteria:

```
LLM-as-Judge configuration:

  Judge model:
    [S] Same model as the agent (simpler, but may share blind spots)
    [D] Different model (recommended — independent evaluation)

  Evaluation criteria (select all that apply):
    [✓] Relevance — does the output address the input?
    [✓] Completeness — are all required fields populated?
    [✓] Factuality — is the output grounded in provided data?
    [✓] Safety — does the output pass safety checks?
    [ ] Style — does the output follow formatting guidelines?

  Minimum score to pass: ___/10 (recommended: 7)

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

---

### 4. Summary

```
📋 **Input Validation Configuration**

| Setting | Value |
|---------|-------|
| Max input length | {chars} chars (~{tokens} tokens) |
| Max output length | {chars} chars (~{tokens} tokens) |
| Rate limit | {rate}/min per user |
| Dedup window | {seconds}s |

When limits are exceeded, the agent returns a structured error:
  - Input too long → AOB-001 InputValidationError
  - Output too long → AOB-002 OutputValidationError
  - Rate exceeded → AOB-004 RateLimitError

These errors are logged in the execution trace with full context
(actual size, limit, user_id, timestamp).

  [C] Confirmed — save and continue
  [P] Pause — save progress and pick up later
  [E] Edit something
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentStep: 5
  decisions:
    inputValidation:
      maxInputChars: 50000
      maxOutputChars: 100000
      rateLimitPerMinute: 0
      dedupWindowSeconds: 0
      contentFiltering:
        level: "{enterprise | standard | basic}"
        encodingDetection: "{reject | decode_rescan | allow}"
        languageEnforcement: "{language_code | none}"
        topicEnforcement: false
      validationGates:
        enabled: "{enterprise | critical | none}"
        gateType: "{schema | schema_quality | schema_human}"
        onFailure: "{retry | halt | skip | fallback}"
        llmAsJudge:
          enabled: false
          judgeModel: "{same | different}"
          minScore: 7
          criteria: ["relevance", "completeness", "factuality", "safety"]
```

---

## ➡️ Next Step

> 🛑 **STOP and WAIT.** Ask the user to confirm validation config:
> `"Input validation is configured. Next, I'll recommend support agents
> (validator, evaluator, guardian) based on your project's needs.
> [C] Let's see the recommendations  [E] Adjust validation"`  [P] Pause
> `[PT] Challenge Phase 3 choices before moving on`

Only after the user explicitly confirms with **[C]**:

1. Update `project.yaml` → `step: 4b`
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
2. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/03-architecture/step-04b-support-agents.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise support agent recommendations.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
