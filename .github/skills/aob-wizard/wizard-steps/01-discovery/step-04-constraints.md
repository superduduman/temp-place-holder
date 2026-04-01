# Phase 1 — Discovery: Step 4 — Constraints & Context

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
> `READING: step-04-constraints.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 1 — Discovery > Step 4: Constraints & Context`
> 2. Ask about constraints using the questions in this file — do NOT improvise
> 3. Ask 2–3 questions at a time, STOP and WAIT for answers
> 4. Cover ALL constraint categories: security, compliance, team, budget, timeline
> 5. Do NOT open `core/` Python files — trust the module references below
> 6. Do NOT suggest architecture or patterns yet — still in Discovery
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Skipping constraint exploration and moving to confirmation
> - ❌ Assuming compliance level without asking the user
> - ❌ Opening `core/config.py` or other Python source files
> - ❌ Suggesting specific enterprise features (that's Architecture Phase 3)
> - ❌ Asking all constraint questions at once
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Understand the non-functional requirements — security,
> compliance, team context, budget, timeline, and technical constraints.
> These determine which enterprise features to enable and how to
> configure the agent.

---

## Core Module References

> **Modules relevant to this step:**
>
> - `core/config.py` → `Settings` — all 30+ configuration fields. The
>   answers in this step directly populate these fields:
>
>   **LLM Backend (`LLMBackend` enum):**
>   - `GEMINI_REST` — public API, API-key auth, env var `GEMINI_API_KEY`
>   - `VERTEX_AI` — GCP SDK, ADC/service-account auth, requires
>     `gcp_project_id`, `gcp_location` (default: `us-central1`)
>
>   **Compliance (`ComplianceMode` enum):**
>   - `HIPAA` — Health Insurance Portability (US healthcare)
>   - `SOC2` — Service Organization Control (SaaS security)
>   - `GDPR` — General Data Protection Regulation (EU privacy)
>   - `NONE` — no specific regulatory framework
>
>   **Safety & Security (all auto-wired in `BaseAgent.run()`):**
>   - `enable_safety_checks` (default: `true`) — runs SafetyMonitor
>   - `block_on_injection` (default: `true`) — raise vs warn on injection
>   - `enable_pii_redaction` (default: `false`) — auto-redact PII
>   - `enable_security_scanning` (default: `true`) — security + PII scan
>
>   **Output Governance:**
>   - `enable_output_classification` (default: `true`) — risk/type/PII
>
>   **Retry & Escalation:**
>   - `enable_retry` (default: `true`) — wrap execute() in RetryEngine
>   - `retry_max_attempts` (default: 3, range: 0-10)
>   - `retry_backoff_base` (default: 1.0s)
>   - `retry_escalation_threshold` (default: 2) — retries before escalation
>
>   **Cost Tracking:**
>   - `track_costs` (default: `true`)
>   - `cost_budget_usd` (default: $100.00/month)
>   - `cost_per_request_limit_usd` (default: $1.00)
>   - `cost_alert_threshold_pct` (default: 80%)
>
>   **Human-in-the-Loop:**
>   - `enable_human_review` (default: `false`)
>   - `human_review_dir` (default: `.human_review`)
>
>   **Memory:**
>   - `enable_memory` (default: `false`)
>   - `memory_dir` (default: `.agent_memory`)
>
> - `core/security/security_agent.py` → `SecurityAgent` — has:
>   - 15 HIPAA rules (5 critical, 6 high, 4 medium)
>   - 10 SOC2 rules
>   - 12 GDPR rules
>   - 16 PII detection patterns
>
> - `core/governance/safety_monitor.py` → `SafetyMonitor` — has:
>   - 13 prompt injection patterns (instruction override, role hijack,
>     system prompt leak, encoding exploits, delimiter injection)
>   - 5 data exfiltration patterns (URL params, curl, wget, fetch, unicode)
>   - 7 dangerous argument patterns (rm -rf, DROP TABLE, fork bomb, etc.)
>   - PII redaction via 16 shared patterns
>
> - `core/providers/gemini_provider.py` → `GeminiProvider` — Gemini REST
> - `core/providers/vertex_provider.py` → `VertexAIProvider` — Vertex AI
>
> All settings are overridable via environment variables prefixed with
> `ENTERPRISE_AGENT_` (e.g. `ENTERPRISE_AGENT_MODEL_NAME`).

---

## Instructions

### 1. Ask about the environment

```
Let's talk about where this agent will live and who manages it.

7. **Where will this run?**
   - 🖥️ On someone's laptop (prototyping/testing)
   - 🏢 On a company server (on-premises)
   - ☁️ In Google Cloud (GCP) — Cloud Run, GKE, Compute Engine
   - 🌐 In another cloud (AWS, Azure)
   - ❓ Not sure yet

8. **Who maintains it?**
   - Just you (solo / non-developer)
   - A small dev team (2-5 people)
   - A large engineering org
   - An operations / DevOps team

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**Map their answers:**

| Deployment          | LLM Backend Impact           | Compliance Impact        |
|--------------------|------------------------------|--------------------------|
| Laptop/prototype   | `gemini_rest` (simplest)     | `basic` usually fine     |
| Company server     | Either works                 | Depends on data          |
| GCP                | `vertex_ai` (native)         | `standard` or `enterprise` |
| AWS/Azure          | `gemini_rest` (API key)      | Depends on data          |
| Not sure           | Default to `gemini_rest`     | Default to `standard`    |

| Team Size           | Features Impact                           |
|--------------------|-------------------------------------------|
| Solo / non-dev     | Keep it simple, fewer features            |
| Small team         | Standard features, basic cost tracking    |
| Large org          | Enterprise features, full compliance      |
| DevOps             | Full enterprise, CI/CD, monitoring        |

### 2. Ask about compliance and security

Based on what they said about data sensitivity in Step 3:

**If they mentioned sensitive data (HIPAA/PHI/PCI/GDPR):**

```
Since you're working with {sensitive data type}, we need to talk
about compliance. A few targeted questions:

  a) Does your organization have existing compliance policies?
     (Security team? Compliance officer? SOC2 certification?)

  b) Do you need audit trails?
     (A record of every decision the agent makes and why)
     → AOB has 18-dimension structured logging that captures this

  c) Should high-risk outputs be held for human review?
     (The agent pauses and waits for a person to approve)
     → AOB's HumanReview module writes review requests to disk

  d) Data residency requirements?
     (Data must stay in a specific country/region)
     → Vertex AI lets you pick the GCP region

  e) Do you need PII auto-redaction?
     (Agent output automatically scrubs SSNs, emails, etc.)
     → AOB detects 16 PII categories and replaces with
       [REDACTED:SSN], [REDACTED:EMAIL], etc.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

**If data is non-sensitive:**

```
Since the data isn't particularly sensitive, we can keep things
simpler. But I still want to check:

  a) Should the agent log what it does?
     (Useful for debugging — AOB logs 18 dimensions per request)

  b) Do you want cost tracking?
     (Tracks API spend per request, per user, with budget alerts)

  c) Any budget constraints?
     (Monthly limit? Per-request limit?)
     → Default: $100/month budget, $1.00/request limit

  d) Do you want the safety net?
     (Prompt injection detection is on by default — catches 13
     attack patterns. Recommended to keep it.)

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 3. Ask about LLM backend

```
Last question in this section — which AI backend should power
your agent?

AOB supports two backends (both use Google's Gemini models):

┌──────────────────────────────────────────────────────────────────┐
│  🔑  GEMINI REST API                                             │
│                                                                   │
│  Auth:      API key (get one free at ai.google.dev)              │
│  Setup:     Set GEMINI_API_KEY environment variable               │
│  Model:     gemini-2.5-flash-exp (default)                       │
│  Pricing:   Pay-per-use (very cheap for Flash models)             │
│  Runs from: Anywhere — laptop, any server, any cloud              │
│  Best for:  Prototyping, small/medium workloads, solo developers  │
│  Limits:    API rate limits apply                                 │
└──────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────┐
│  ☁️  GOOGLE VERTEX AI                                            │
│                                                                   │
│  Auth:      GCP IAM (service account or user credentials)         │
│  Setup:     Set GOOGLE_CLOUD_PROJECT + gcloud auth                │
│  Model:     Same Gemini models, accessed through Vertex SDK       │
│  Pricing:   GCP billing (usage-based)                             │
│  Runs from: GCP (native), or anywhere with GCP credentials        │
│  Best for:  Production, regulated industries, enterprise teams    │
│  Benefits:  Data stays in your GCP region, VPC-SC support,        │
│             IAM controls, audit logging, no API key to manage     │
│  Requires:  GCP project ID + location (default: us-central1)     │
└──────────────────────────────────────────────────────────────────┘

🤔 **Not sure?** Start with Gemini REST API — it's the fastest way
   to get going. You can switch to Vertex AI later by changing one
   config value. Your agent code stays exactly the same.

Which backend fits your situation?

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**If they choose Vertex AI, ask immediately:**

```
For Vertex AI, I need two things:
  - GCP Project ID: ___
  - GCP Region (default is us-central1): ___

If you're not sure about the region, us-central1 is a good default
for North America. For EU data residency, use europe-west1.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Get their GCP project ID and region before
> proceeding to the next question.

### 4. Ask about timeline and priorities

```
Two more quick questions:

9.  **Timeline:** Is this...
    - 🔥 Urgent — need it this week
    - 📅 Near-term — next few weeks
    - 🔬 Exploratory — no deadline, just learning

10. **Priority:** What matters most to you?
    - 🚀 Speed — get something working fast
    - 🛡️ Quality — make sure it's robust and well-tested
    - 📊 Accuracy — the agent's outputs must be highly reliable
    - 💰 Cost — keep LLM usage costs minimal

    (Pick one or two — this helps me calibrate recommendations)

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**Map priorities to feature recommendations:**

| Priority    | Feature Adjustments                                |
|------------|---------------------------------------------------|
| 🚀 Speed  | `basic` compliance, fewer tools, `prompt_chaining` |
| 🛡️ Quality | `standard`+ compliance, full review cycle, tests  |
| 📊 Accuracy| `reflection` pattern, validation, more test cases |
| 💰 Cost    | Lower budget, `caching` pattern, cost limits      |

### 5. Summarize constraints

```
📋 **Constraints & Context Summary**

| Aspect      | Your Situation                                     |
|-------------|---------------------------------------------------|
| Deployment  | {where it runs}                                    |
| Team        | {who maintains it}                                 |
| Compliance  | {level} — {mode if applicable}                    |
| LLM Backend | {Gemini REST / Vertex AI}                         |
| GCP Project | {project ID if Vertex}                             |
| Timeline    | {urgency}                                          |
| Priority    | {what matters most}                                |
| Budget      | {any limits or defaults}                           |
| Safety      | {injection detection, PII redaction, etc.}        |

Everything look right?

  [A] Ask me more — let me explain any of these in detail
  [C] Continue — let's wrap up discovery
  [P] Pause — save progress and pick up later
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
    deployment: "{laptop/company-server/gcp/aws-azure/unknown}"
    team: "{solo/small-team/large-org/devops}"
    compliance:
      level: "{basic/standard/enterprise}"
      mode: "{HIPAA/SOC2/GDPR/NONE}"
      auditTrail: true
      humanReview: false
      piiRedaction: false
      dataResidency: ""
    llmBackend: "{gemini_rest/vertex_ai}"
    gcpProjectId: "{project-id or empty}"
    gcpLocation: "{us-central1 or specified}"
    timeline: "{urgent/near-term/exploratory}"
    priorities: ["{speed/quality/accuracy/cost}"]
    budget:
      monthlyLimitUsd: 100.0
      perRequestLimitUsd: 1.0
      alertThresholdPct: 80.0

constraints:
  - "{constraint 1 from user}"
  - "{constraint 2 from user}"
```

---

## ➡️ Next Step

When constraints and compliance needs are confirmed:

1. Update `project.yaml` → `step: 5`
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
2. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/01-discovery/step-05-confirm.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise the confirmation step.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
