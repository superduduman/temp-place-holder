# AOB — Welcome to the Agent Orchestration Builder

> ## FOR AI FACILITATORS — ENTRY INSTRUCTIONS
>
> 1. Present ALL sections of this file to the user (welcome, time guide, modes)
> 2. End with the 4-mode menu and STOP — do NOT proceed until user chooses
> 3. Do NOT read any other wizard step file until the user picks a mode
> 4. Start your response with: `📍 Welcome — Mode Selection`
>
> When the user chooses a mode, follow the routing in your agent file
> (`aob-wizard-agent.md` → `<handler type="mode-routing">`).

> **FOR AI FACILITATORS:** Use a clear phase banner:
>
> ```
> ═══════════════════════════════════════════════════════════════════
>    👋 WELCOME TO AOB — Agent Orchestration Builder
> ═══════════════════════════════════════════════════════════════════
> ```
>
> Present all sections below. End with the 4-mode menu clearly
> formatted with boxes around each option. See Rule 5 in wizard-facilitator.md
> for full formatting guidelines.

> **Build production-grade AI agents by describing what you want in
> plain English.** No coding required. No Python on your machine.
> Just open the folder in VS Code or Cursor and start talking.

> ⚠️ **MODEL COMPATIBILITY:** This wizard requires a capable AI model
> with file-reading (tool-use) support. Recommended: Claude 3.5 Sonnet,
> Claude Opus 4, GPT-4o, Gemini 2.5 Pro. See
> [`MODEL-REQUIREMENTS.md`](MODEL-REQUIREMENTS.md) for the full
> compatibility guide. Models that cannot read files (or that skip
> reading them) will produce very poor results.

---

## What Is This?

AOB is a **chat-based meta-agent** — it doesn't run agents, it **designs and builds them for you**.
You describe what you need through a guided conversation. AOB produces a complete,
self-contained agent project: code, tests, docs, deployment files, and enterprise
infrastructure — all generated to your specifications.

**What's Included:**

| Capability | What You Get |
|-----------|-------------|
| 60 workflow patterns | Foundation (8), System (14), Advanced (14), Agent (10), Protocol & Infrastructure (9), Prompt Engineering & Trust (5) |
| 3 framework targets | LangChain, Google ADK, raw Python |
| 6 agent types | Reasoning, Data Processing, Research, Analysis, Knowledge, Custom |
| 5 multi-agent topologies | Supervisor, pipeline, swarm, hierarchical, event-driven |
| Enterprise security | PII detection (16 types), prompt injection defense (13 patterns), compliance (HIPAA/SOC2/GDPR) |
| Operations tooling | Alerting, structured logging, JSONL tracing, health checks, runbook generation |
| Full code generation | Agent code, tests, docs, Docker/K8s/CI deployment files |

---

### Progress Tracking

Your wizard progress is automatically tracked in `project-state.yaml` — a
living state file that records every completed step, decision, and generated
file. This means:

- **Resume anytime** — close the editor, come back tomorrow, the state file
  remembers exactly where you left off
- **Validate progress** — run `Ctrl+Shift+P` > `Run Task` > `AOB: Validate
  Current Phase` to independently confirm all outputs exist
- **Recovery** — if the AI loses track, say "read project-state.yaml" to
  re-orient it instantly

> See `.github/skills/aob-wizard/wizard-steps/QUICK-REFERENCE.md` for troubleshooting tips.

---

## What to Expect — Time & Effort Guide

Before you start, here's what the full **New Project** wizard involves so you can
plan your time. Every other mode (Diagnose, Surgical, Learn) is much shorter.

### Full Wizard Phases at a Glance

> ⚠️ **FOR AI FACILITATORS — CRITICAL WARNING:**
> The table below is a **SUMMARY ONLY** — it is NOT the wizard.
> You **MUST** read each step file (`.github/skills/aob-wizard/wizard-steps/XX-phase/step-NN-*.md`)
> when you reach that phase. The step files contain the actual
> instructions, templates, quality gates, and criteria. If you try
> to run the wizard from this table alone, you will produce output
> that scores 1–3 out of 10. **Do NOT improvise from summaries.**

| # | Phase | You Do | Time Est. | Can Pause After? |
|---|-------|--------|-----------|------------------|
| 0 | **Project Setup** | Name your project, set goals | ~2 min | ✅ Yes |
| 1 | **Discovery** | Describe your problem, explore requirements, identify data sources & constraints | ~15–25 min | ✅ Yes |
| 2 | **Ideation** | Review pattern options, pick an approach | ~10–15 min | ✅ Yes |
| 3 | **Architecture** | Choose LLM, tools, enterprise features, security, ops | ~15–25 min | ✅ Yes |
| 4 | **Design** | Review & refine agent config and system prompt | ~10–15 min | ✅ Yes |
| 5 | **Generation** | Watch — I generate the code (you review it) | ~2–5 min | ✅ Yes |
| 6 | **Review** | Respond to Devil's Advocate & Expert Panel findings | ~10–20 min | ✅ Yes |
| 7 | **Documentation** | Watch — I generate docs & runbook | ~2–3 min | ✅ Yes |
| 8 | **Testing** | Review generated tests, run them | ~5–10 min | ✅ Yes |
| 9 | **Deployment** | Pick target (Docker/K8s/CI/ZIP), review output | ~5–10 min | ✅ Done! |

### Total Time Estimates

| Approach | Estimated Duration |
|----------|-------------------|
| **Focused, straight-through** | ~60–90 minutes |
| **Thoughtful, exploring options** | ~90–120 minutes |
| **Complex multi-agent system** | ~2–3 hours |
| **Quick single-purpose agent** | ~30–45 minutes (skip optional phases) |

### Working in Pieces

You can **pause and resume at any point**. Your progress is saved to `project.yaml`
after every phase, so you can:

- Close the editor and come back tomorrow
- Do Discovery today, Architecture next week
- Skip ahead if you already know what you want (Surgical mode)

> 💡 **The busiest phases are Discovery (1) and Architecture (3)** — those are where
> most decisions happen. If you're short on time, start there and pause after.
> Everything from Generation onward is mostly automatic.

---

## [N] New Project — Full Wizard

Start the guided 10-phase workflow. I'll walk you through everything.
Your progress will be tracked in `project-state.yaml` — a state file
that records every step, decision, and generated file so you can
pause, resume, and validate at any point.

1. **Project Setup** — Name your project, create `project-state.yaml` (~2 min)
2. **Discovery** — Understand what you're building, explore requirements, data, constraints (~15–25 min)
3. **Ideation** — Explore patterns, recommend architecture (~10–15 min)
4. **Architecture** — Select LLM, tools, enterprise features, security, ops (~15–25 min)
5. **Design** — Build agent config, system prompt, final spec (~10–15 min)
6. **Generation** — Generate complete agent code (~2–5 min, mostly automatic)
7. **Review** — Devil's Advocate + Expert Panel analysis (~10–20 min)
8. **Documentation** — Auto-generate docs and runbook (~2–3 min, automatic)
9. **Testing** — Unit tests, CSV harness, security tests (~5–10 min)
10. **Deployment** — Package for Docker, K8s, CI/CD, or ZIP (~5–10 min)

**To start:** Choose `[N]` below.

---

## [D] Diagnose Existing -- Enterprise Readiness Assessment

Point me at an existing AI agent codebase and I'll perform a
**15-category enterprise readiness assessment** (150 source-cited
criteria), producing a maturity scorecard with a prioritized
enhancement roadmap.

### How It Works

1. Tell me the path to your project (e.g., `./my-agent/`, `./src/`)
2. I'll scan the repo: framework detection, architecture mapping, tech stack
3. I'll assess 15 enterprise dimensions (10 criteria each, every one source-cited)
4. You'll get a ranked scorecard with maturity classification
5. You'll get a prioritized enhancement roadmap with effort estimates

### The 4-Step Diagnose Flow

| Step | File | What Happens |
|------|------|-------------|
| 1 | `diagnose/step-01-repo-scan.md` | Repo discovery -- framework, architecture, LLM provider, tech stack detection |
| 2 | `diagnose/step-02-assessment.md` | 15-category assessment -- 150 criteria scored 0-10 with source citations |
| 3 | `diagnose/step-03-scorecard.md` | Maturity scorecard -- ranked facets, enterprise baseline comparison, export option |
| 4 | `diagnose/step-04-enhance.md` | Enhancement roadmap -- prioritized fixes, effort estimates, quick wins, timeline |

### Assessment Categories (15)

| # | Category | What I Check |
|---|----------|-------------|
| 1 | **Architecture & Design Patterns** | Workflow pattern, config separation, SRP, DI, state management, idempotency |
| 2 | **Prompt Engineering Quality** | Structure, output format, few-shot, boundaries, externalization, CoT, versioning |
| 3 | **Error Handling & Resilience** | Exception wrapping, classification, backoff, degradation, escalation, circuit breakers |
| 4 | **Security** | Secrets, prompt injection defense, PII, input/output validation, rate limiting, CVEs |
| 5 | **Observability & Operations** | Structured logging, correlation IDs, tracing, alerting, health checks, dashboards |
| 6 | **Cost Management & Efficiency** | Token tracking, budget limits, model tiering, caching, context optimization |
| 7 | **Data Quality & Validation** | Schemas, type enforcement, null handling, classification, grounding, hallucination mitigation |
| 8 | **Testing & Quality Assurance** | Unit tests, LLM mocking, edge cases, security tests, CI, regression, performance benchmarks |
| 9 | **Compliance & Governance** | Framework ID, audit trail, retention, access control, consent, breach readiness, HITL |
| 10 | **Scalability & Performance** | Concurrency, rate limiting, backpressure, connection pooling, horizontal scaling, load testing |
| 11 | **Repeatability & Determinism** | Temperature/seed config, pinned deps, snapshot comparison, environment parity, prompt stability |
| 12 | **Agent Workflow & Orchestration** | Pattern clarity, step boundaries, tool discipline, routing, loop limits, multi-agent comms |
| 13 | **Latency & Response Quality** | Latency measurement, streaming, parallel execution, SLOs, confidence scoring |
| 14 | **Documentation & Knowledge** | README, architecture docs, API reference, runbook, config reference, ADRs, changelog |
| 15 | **Deployment & Infrastructure** | Docker, IaC, CI/CD, env separation, health probes, resource limits, secrets management, TLS |

### Maturity Levels

| Level | Score | Classification |
|---|---|---|
| 1 | 0-37 / 150 | Prototype |
| 2 | 38-75 / 150 | Development |
| 3 | 76-112 / 150 | Production-Ready |
| 4 | 113-150 / 150 | Enterprise-Grade |

Every criterion cites its authoritative source (Google Cloud Architecture,
promptingguide.ai, OWASP, SRE practices, NIST, Twelve-Factor App, etc.)
so you know exactly WHY each item matters for enterprise readiness.

---

## [S] Surgical — Jump to a Specific Capability

Skip the full wizard. Tell me exactly what you need. Every capability below maps to a specific area of the 15-category enterprise readiness framework — so anything you can diagnose, you can also surgically improve.

### 🔍 Diagnose First (Full or Scoped)

| Say This | What Happens |
|----------|-------------|
| "Diagnose my agent" | Full 15-category enterprise readiness assessment (150 criteria, maturity score, roadmap) |
| "Check my [category name]" | Single-category deep dive — name any of the 15 categories below |

→ *Step files: `diagnose/step-01-repo-scan.md` → `diagnose/step-02-assessment.md`*

---

### 1. Architecture & Design Patterns

| Say This | What Happens |
|----------|-------------|
| "What patterns exist?" | Browse 60 workflow patterns with descriptions |
| "Help me choose an agent type" | 6 agent types with use cases and trade-offs |
| "Set up a multi-agent topology" | 5 topology options (supervisor, pipeline, swarm, hierarchical, event-driven) |
| "Explore ideation methodologies" | 15 creative + analytical methods (SCAMPER, TRIZ, Six Thinking Hats, etc.) |
| "Pressure test my architecture" | Full pressure-test-engine menu — 8 challenge methods |
| "Assess my requirements" | Guided requirements questionnaire |

→ *Step files: `01-discovery/`, `02-ideation/`, `pressure-test-engine.md`*

### 2. Prompt Engineering Quality

| Say This | What Happens |
|----------|-------------|
| "Choose a prompting technique" | All 11 techniques — CoT, ReAct, Tree of Thoughts, Graph of Thoughts, Self-Reflection, Constitutional AI, Plan & Solve, Few-Shot, Prompt Chaining, Tool Calling, RAG |
| "Review my system prompt" | Structure, output format, boundaries, and safety audit |
| "Externalize prompts" | Move prompts to external `.txt` files |
| "Add few-shot examples" | Configure few-shot prompt patterns |

→ *Step files: `04-design/step-01-config.md`*

### 3. Error Handling & Resilience

| Say This | What Happens |
|----------|-------------|
| "Configure retry/escalation" | Set up 3-level error escalation (retry → model upgrade → human review) |
| "Add circuit breakers" | Circuit breaker pattern configuration |
| "Configure degradation" | Graceful degradation paths |

→ *Step files: `03-architecture/`*

### 4. Security

| Say This | What Happens |
|----------|-------------|
| "Check security" | Full security review (secrets, vulns, PII) |
| "Scan for PII" | 16-type PII pattern scan across files |
| "Add safety monitoring" | Configure prompt injection + exfil defenses |
| "Check compliance" | HIPAA/SOC2/GDPR rule-by-rule audit |

→ *Step files: `06-review/`, `03-architecture/step-03-enterprise.md`*

### 5. Observability & Operations

| Say This | What Happens |
|----------|-------------|
| "Set up logging" | Structured JSON logging with correlation IDs |
| "Set up tracing" | JSONL execution tracing with span trees |
| "Set up alerting" | Configure alert rules for errors, cost, latency |
| "Health check" | Dependency health check configuration |
| "Generate runbook" | Auto-generate operational runbook |
| "View dashboard" | View agent performance metrics |

→ *Step files: `03-architecture/step-03-enterprise.md` §9*

### 6. Cost Management & Efficiency

| Say This | What Happens |
|----------|-------------|
| "Set up cost tracking" | Token tracking + per-request cost records + budget alerts |
| "Configure model tiering" | Route requests by cost/complexity |
| "Add caching" | Response caching configuration |
| "Optimize context" | Context window efficiency patterns |

→ *Step files: `03-architecture/step-03-enterprise.md`*

### 7. Data Quality & Validation

| Say This | What Happens |
|----------|-------------|
| "Explore data sources" | Scan files/BigQuery, build data ontology |
| "Add input validation" | Length limits, content filters, rate limiting |
| "Add schema validation" | Type enforcement, null handling |

→ *Step files: `01-discovery/step-02-data.md`, `03-architecture/`*

### 8. Testing & Quality Assurance

| Say This | What Happens |
|----------|-------------|
| "Generate tests" | Unit tests, CSV harness, security tests |
| "Run performance benchmarks" | Latency + throughput test generation |

→ *Step files: `08-testing/`*

### 9. Compliance & Governance

| Say This | What Happens |
|----------|-------------|
| "Check compliance" | HIPAA/SOC2/GDPR rule-by-rule audit |
| "Add human review to workflow" | HITL approval gates at workflow nodes |
| "Configure audit trail" | Audit logging + retention setup |
| "Set up access control" | Role-based access configuration |

→ *Step files: `03-architecture/step-03-enterprise.md`*

### 10. Scalability & Performance

| Say This | What Happens |
|----------|-------------|
| "Configure concurrency" | Async patterns + connection pooling |
| "Add rate limiting" | Rate limit + backpressure configuration |
| "Set up load testing" | Load test harness generation |

→ *Step files: `03-architecture/`*

### 11. Repeatability & Determinism

| Say This | What Happens |
|----------|-------------|
| "Fix non-determinism" | Temperature/seed config, prompt stability patterns |
| "Pin dependencies" | Dependency pinning + snapshot comparison setup |
| "Set up environment parity" | Dev/staging/prod environment matching |

→ *Step files: `04-design/step-01-config.md`*

### 12. Agent Workflow & Orchestration

| Say This | What Happens |
|----------|-------------|
| "Set up a multi-agent topology" | 5 topology options with trade-offs |
| "Add support agents" | Validator, evaluator, guardian agent recommendations |
| "Configure tool discipline" | Tool call limits + routing rules |
| "Add loop protection" | Loop detection + circuit breaker for agents |

→ *Step files: `03-architecture/step-04-support-agents.md`, `02-ideation/step-02-topology.md`*

### 13. Latency & Response Quality

| Say This | What Happens |
|----------|-------------|
| "Measure latency" | SLO configuration + latency measurement |
| "Add streaming" | Streaming response configuration |
| "Add parallel execution" | Parallel tool call patterns |
| "Add confidence scoring" | Output confidence + quality scoring |

→ *Step files: `03-architecture/`*

### 14. Documentation & Knowledge

| Say This | What Happens |
|----------|-------------|
| "Write docs" | Generate README, API docs, architecture docs |
| "Generate runbook" | Operational runbook generation |
| "Write ADRs" | Architecture Decision Records |

→ *Step files: `07-documentation/`*

### 15. Deployment & Infrastructure

| Say This | What Happens |
|----------|-------------|
| "Help me deploy" | Docker, K8s, CI/CD, or ZIP packaging |
| "Set up CI/CD" | GitHub Actions or Cloud Build pipeline |
| "Configure health probes" | Liveness + readiness probe setup |
| "Set up secrets management" | Vault / Secret Manager configuration |

→ *Step files: `09-deployment/`*

---

### Code Generation

| Say This | What Happens |
|----------|-------------|
| "Generate agent code" | Full agent project from config |
| "Build a multi-agent system" | Multi-agent project with topology |
| "Generate from config" | Generate from existing `project.yaml` |

→ *Step files: `05-generation/`*

### Review & Quality

| Say This | What Happens |
|----------|-------------|
| "Review my agent" | Devil's Advocate architecture review |
| "Run expert panel" | Multi-perspective expert review (Security, Performance, UX, Compliance) |

→ *Step files: `06-review/`*

---

## [L] Learn — Browse What AOB Can Do

Not ready to build yet? Explore what's available:

| Topic | What You'll See |
|-------|----------------|
| "Show me all patterns" | 60 workflow patterns organized by category |
| "What agent types exist?" | 6 agent types with descriptions and use cases |
| "What topologies are available?" | 5 multi-agent topologies with trade-offs |
| "What enterprise features exist?" | Full feature matrix: security, compliance, ops |
| "How does the wizard work?" | 10-phase overview with question counts |
| "What's in the core library?" | Module index with 41 modules across 17 subpackages |

→ *Reference files: `CAPABILITIES.md`, `MODULE-INDEX.md`, `wizard-facilitator.md`*

---

## Choose Your Mode

**How would you like to use AOB today?** Pick one:

| Option | Mode | Best For |
|--------|------|----------|
| **[N]** | **New Project** | Build an agent from scratch — full guided wizard (10 phases) |
| **[D]** | **Diagnose Existing** | Analyze an existing repo/agent for enterprise readiness |
| **[S]** | **Surgical** | Jump directly to a specific capability (review, security scan, add a feature) |
| **[L]** | **Learn** | Browse patterns, capabilities, and what AOB can do |

> 💡 **Not sure?** Just describe what you need and I'll route you to the right mode.

**Present the menu above. Then STOP — wait for the user to choose before doing anything else.**

---

> ## ⚠️ WHEN THE USER RESPONDS — ROUTING REFERENCE
>
> *(Do NOT present this block to the user. This is your internal routing reference.)*
>
> Your agent file (`aob-wizard-agent.md`) has the full routing table.
> Quick reference:
>
> | User Says | LOAD, READ ENTIRE FILE, then EXECUTE |
> |-----------|--------------------------------------|
> | **[N]**, "new", "build", "create" | `.github/skills/aob-wizard/wizard-steps/00-project-setup.md` |
> | **[D]**, "diagnose", "check", "scan" | `.github/skills/aob-wizard/wizard-steps/diagnose/step-01-repo-scan.md` |
> | **[S]**, or names a specific capability | Match to the [S] tables above → that step file |
> | **[L]**, "learn", "browse", "what can" | `.github/skills/aob-wizard/wizard-steps/CAPABILITIES.md` |
> | "resume", "continue" | `aob-projects/` → `project-state.yaml` → step file in `current_position.step_file` |
>
> **DO NOT CONTINUE PAST THIS POINT. STOP AND WAIT FOR USER INPUT.**
