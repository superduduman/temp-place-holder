# AOB � Agent Orchestration Builder

> **Build production-grade AI agents by describing what you want in
> plain English.** No coding required. No Python on your machine.
> Just open the folder in VS Code or Cursor and start talking.

---

## What Can I Do With This?

AOB works in **four modes** � pick whichever fits your situation:

| Mode | What You Do | What You Need | Result |
|------|-------------|---------------|--------|
| **New Project** | Walk through a guided 10-phase conversation | VS Code or Cursor + AI chat | Complete agent project: code, tests, docs, deployment files |
| **Diagnose Existing** | Point at an existing codebase for assessment | Same + existing code | 15-category enterprise readiness scorecard (150 criteria) with maturity classification and enhancement roadmap |
| **Surgical** | Jump directly to a specific capability | Same | Targeted output � review a file, scan for PII, diagnose an agent, etc. |
| **Learn** | Browse patterns, features, and docs | Same | Knowledge � understand what's available before committing |

> **Entry point:** Always start with `WIZARD-START.md` to choose your mode.

Both modes are markdown-driven. The AI reads `.md` files in this folder
as behavioral instructions � no Python runs during the design process.

---

## Quick Start (2 Minutes)

1. Open this workspace folder in **VS Code** or **Cursor**
2. Open the AI chat panel (`Ctrl+Shift+I` in VS Code, `Ctrl+L` in Cursor)
3. Say one of these:

| What you want | What to say |
|---------------|-------------|
| Build a new agent from scratch | *"Use AOB to help me build a customer support routing agent"* |
| Review existing code | *"Use the AOB review workflow to analyze my agent in ./agents/my-agent/"* |
| Run a security scan | *"Use AOB to scan ./src/ for PII and security issues"* |
| Diagnose an agent config | *"Use AOB diagnostics on my agent"* |
| Just explore what's possible | *"What can AOB do?"* |

The AI reads the wizard-steps folder and knows what to do.

---

## The Full Wizard � 10 Phases

When you go through the full wizard, here's the journey:

```
YOU DESCRIBE --? AI ASKS QUESTIONS --? AI BUILDS EVERYTHING
    ?                   ?                      ?
 "I need an          Discovery              Code, tests,
  agent that..."     Architecture            docs, Docker,
                     Design choices          CI/CD � done
```

| # | Phase | What Happens | You Do | AI Does |
|---|-------|-------------|--------|---------|
| 0 | **Setup** | Create project folder and name it | Answer 2-3 questions | Create `project.yaml` to track everything |
| 1 | **Discovery** | Understand your requirements, data, constraints | Describe your problem, data sources, sensitivity | Map data landscape, flag PII, assess compliance needs |
| 2 | **Ideation** | Explore approaches and pick a pattern | React to options, choose favorites | Present 60 patterns with pros/cons, recommend best fit |
| 3 | **Architecture** | Lock in LLM backend, tools, enterprise features | Pick Gemini REST vs Vertex AI, toggle features | Configure provider, tools, compliance level, safety, costs |
| 4 | **Design** | Build the agent config and system prompt | Review and approve | Generate `AgentConfig` YAML + system prompt |
| 5 | **Generation** | Create all project files | Review what was created | Generate 8 files: agent code, workflow, config, tests, docs |
| 6 | **Review** | Quality check the design | Read findings, decide what to fix | Devil's Advocate critique + 4-expert panel (Security, Performance, UX, Compliance) |
| 7 | **Documentation** | Generate comprehensive docs | Review and approve | Create README, architecture docs, compliance docs, API docs |
| 8 | **Testing** | Build and run test suites | Define test cases or accept suggestions | pytest unit tests + CSV data-driven test harness + security tests |
| 9 | **Deployment** | Package for production | Pick targets (Docker, K8s, CI/CD, ZIP) | Generate Dockerfile, K8s manifests, GitHub Actions CI, or ZIP |

**Every phase stops and waits for you.** Nothing auto-advances. You're
always in control.

At the end, you have a complete project folder:

```
aob-projects/my-agent/
+-- my_agent.py           ? Your agent (extends BaseAgent)
+-- workflow.py            ? LangGraph workflow implementing your pattern
+-- config.yaml            ? Runtime config (edit without touching code)
+-- tools.py               ? Tool functions with @tool decorator
+-- requirements.txt       ? Python dependencies
+-- .env.example           ? API key template
+-- README.md              ? Setup and usage docs
+-- tests/
�   +-- test_my_agent.py   ? pytest suite with mock LLM
�   +-- test_cases.csv     ? Data-driven test cases
+-- docs/
�   +-- ARCHITECTURE.md
�   +-- COMPLIANCE.md
�   +-- TESTING.md
+-- deploy/
    +-- Dockerfile
    +-- k8s-manifest.yaml
    +-- .github/workflows/ci.yml
```

---

## Surgical Mode � Jump to Any Capability

You don't have to run the full wizard. Every capability works
standalone. Just tell the AI what you want:

### Agent Design & Creation

| Capability | What to say | What you get |
|------------|-------------|-------------|
| **Pattern Explorer** | *"Show me AOB's workflow patterns for a data processing agent"* | Comparison of relevant patterns with pros, cons, complexity, and recommendation |
| **Architecture Blueprint** | *"Help me architect an agent with BigQuery access and PII protection"* | Tool selection, enterprise feature config, data flow diagram |
| **Code Generation** | *"Generate an AOB agent from this config"* (provide YAML) | Complete agent project (8 files) |
| **System Prompt Builder** | *"Help me write a system prompt for a medical triage agent"* | Structured prompt with safety rails and compliance guardrails |

### Review & Quality

| Capability | What to say | What you get |
|------------|-------------|-------------|
| **Devil's Advocate Review** | *"Review my agent design � play devil's advocate"* | Critical analysis of failure modes, security gaps, scalability, error handling, compliance |
| **Expert Panel** | *"Run an expert panel review on my agent"* | 4 independent reviews: Security, Performance, UX, Compliance � each with verdict and findings |
| **Code Review** | *"Review my agent code in ./agents/my-agent/"* | 10 analyzer categories: security, architecture, code quality, testing, error handling, performance, docs, logging, config, dependencies |
| **Diagnostics & Enterprise Readiness** | *"Diagnose my agent"* or *"Evaluate my repo for enterprise readiness"* or *"Check my [category name]"* | Full 15-category enterprise readiness assessment (150 source-cited criteria), maturity scorecard (Prototype → Enterprise-Grade, scored 0–150), enterprise baseline comparison, prioritized enhancement roadmap. Specify a category name to scope to one area. |

### Security & Compliance

| Capability | What to say | What you get |
|------------|-------------|-------------|
| **PII Scan** | *"Scan this code for PII exposure"* | Detection across 16 PII types (SSN, email, credit card, phone, medical records, etc.) |
| **Compliance Audit** | *"Run a HIPAA compliance check on my agent"* | Scored audit against 15 HIPAA rules (or 10 SOC2, or 12 GDPR) |
| **Safety Check** | *"Check my prompts for injection vulnerabilities"* | Test against 13 injection patterns, 5 exfiltration patterns, 7 dangerous arg patterns |
| **Security Scan** | *"Scan my code for vulnerability patterns"* | 5 secret-leak patterns + 8 vulnerability patterns (eval, subprocess, pickle, SSRF, etc.) |

### Testing & Deployment

| Capability | What to say | What you get |
|------------|-------------|-------------|
| **CSV Test Suite** | *"Create a CSV test suite for my agent"* | Data-driven test file � each row is a test case, no code needed |
| **Test Runner** | *"Run tests on my agent"* | Execute pytest + CSV harness, report pass/fail with latency and missing substrings |
| **Snapshot Compare** | *"Compare these two executions for regression"* | Field-by-field diff of execution traces |
| **Package for Docker** | *"Package my agent for Docker + K8s"* | Dockerfile, .dockerignore, K8s manifest with health probes and resource limits |
| **CI/CD Pipeline** | *"Generate a CI/CD pipeline for my agent"* | GitHub Actions workflow: lint ? test ? build ? push |

### Data & Knowledge

| Capability | What to say | What you get |
|------------|-------------|-------------|
| **Data Discovery** | *"Scan my CSV files to understand the data"* | Column names, types, sample values, PII flags, relationships between tables |
| **BigQuery Discovery** | *"Connect to my BigQuery tables and map them"* | Ontology: entities, fields, categories, cross-table relationships |
| **Data Questionnaire** | *"Generate clarification questions for ambiguous data"* | Markdown questionnaire � fill it in, feed it back, AI refines understanding |

### Monitoring (Requires Python)

| Capability | What to say | What you get |
|------------|-------------|-------------|
| **Dashboard** | *"Show me my agent's performance dashboard"* | 14 metrics: success rate, cost, latency percentiles, error breakdown, model usage |
| **Cost Report** | *"How much has my agent spent?"* | Per-model cost breakdown with budget alert status |

---

## What's Built In � Enterprise Features at a Glance

Every agent you create with AOB can use these features. They're already
implemented in the `core/` library � the wizard just helps you pick
which ones to turn on.

| Feature | What It Does | Off by Default? |
|---------|-------------|-----------------|
| **Safety Monitor** | Blocks prompt injection (13 patterns), data exfiltration (5 patterns), dangerous tool use (7 patterns) | On |
| **PII Redaction** | Auto-detects and masks 16 types of personal information | Off � turn on for sensitive data |
| **Compliance Rules** | Audits against HIPAA (15 rules), SOC2 (10), GDPR (12) | On (mode: HIPAA by default) |
| **Cost Tracking** | Logs every LLM call with token counts and dollar costs. Budget alerts when spending approaches limit | On (budget: $100) |
| **Retry Engine** | Exponential backoff with jitter. 3-level escalation: retry ? model upgrade ? human review | On (max 3 retries) |
| **Human Review** | High-risk outputs held in approval queue. JSON files with output + risk assessment + reviewer notes | Off � turn on for regulated workflows |
| **Agent Memory** | Session memory (per-conversation) + long-term memory (cross-session) with data classification labels | Off � turn on for stateful agents |
| **Output Classification** | Auto-tags every output with type (6 categories), risk level (4 levels), PII presence | On |
| **Prompt Governance** | SHA-256 version-tracks every prompt template. Full diff history for audit compliance | On |
| **18-Dimension Logging** | Structured logs with request_id, cost, tokens, latency, compliance framework, security classification, and 12 more fields | On |
| **Execution Tracing** | Records every step of the pipeline with timing, inputs, outputs, costs. Tamper-proof SHA-256 checksums | On |
| **Execution Snapshots** | Captures full execution state for regression testing. Diff two runs field-by-field | Available via CLI |
| **Alerting Engine** | Monitors error rate, cost, latency, consecutive errors. Alerts via log callout boxes + optional email | On (log channel) |
| **Structured Logging** | JSON logs with correlation IDs propagated via contextvars. Zero external dependencies | On |
| **JSONL Tracing** | Records every LLM/tool call as a span. Daily JSONL rotation + ASCII tree summary + optional BigQuery export | On (JSONL) |
| **Health Checks** | Pure-Python CLI that tests LLM, BigQuery, disk, network. Exit code: 0=healthy, 1=degraded, 2=unhealthy | On |
| **Auto-Generated Runbook** | 10-section Markdown ops guide tailored to agent config: startup, monitoring, alerting, troubleshooting, rollback | On |

---

## 60 Workflow Patterns

When you build an agent, you pick a workflow pattern � this determines
how your agent processes requests. AOB has 60 patterns in 6 categories:

| Category | Count | Examples | When to Use |
|----------|-------|---------|-------------|
| **Foundation** | 8 | Prompt Chaining, Routing, Reflection, ReAct, Planning, Tool Calling, Parallelization, Multi-Agent | Most agents � these have full code generation support |
| **System** | 14 | Supervisor, Orchestrator, Pipeline, Map-Reduce, Consensus, Pub/Sub, Streaming | Complex multi-step or multi-agent architectures |
| **Advanced** | 14 | Hierarchical, Meta-Agent, Self-Improving, Adversarial, Swarm, Evolutionary, Ensemble | Research, cutting-edge, or specialized use cases |
| **Protocol & Infrastructure** | 9 | A2A Agent Card, MCP Tool Server, Budget-Aware Routing, Model Armor, Memory Bank, Grounded Generation, Multi-Modal, Event-Driven ADK, Callback & Escalation | Enterprise ADK, inter-agent protocols, GCP-native features |
| **Agent** | 10 | Conversational, Autonomous, Collaborative, Teacher-Student, Critic, Explorer | Persona or interaction-style focused agents |
| **Prompt Engineering & Trust** | 5 | Prompt Chaining Guards, Trust Scoring, Output Validation, Prompt Injection Defense, Confidence Calibration | Prompt safety, output trust, and reliability patterns |

The 8 **Foundation patterns** generate complete LangGraph workflow code.
The remaining 52 provide architecture blueprints and design guidance.

---

## Two Audiences, One Tool

### Non-Technical Users (No Python)

Everything up to Phase 5 (Generation) works entirely through chat.
You describe, the AI builds. You get a complete project folder with
all the code, tests, docs, and deployment files ready to hand off to
a developer or DevOps team.

**You can also use any Surgical Mode capability** � reviews, scans,
diagnostics, test case creation � all through chat, no code.

### Developers (With Python)

When you're ready to run the agent, you'll need Python 3.10+. The
generated project includes everything:

```bash
cd aob-projects/my-agent/
pip install -r requirements.txt    # Install dependencies
cp .env.example .env               # Add your API key
pytest tests/ -v                   # Run tests (mock mode � no API key needed)
python my_agent.py                 # Run the agent
```

**Optional Python-powered features** extend what you can do:

| Feature | Command | What It Does |
|---------|---------|-------------|
| **CLI** | `aob wizard` | Launch the wizard from the command line |
| **Generate** | `aob generate --config design/agent-config.yaml` | Generate agent from config file |
| **Diagnose** | `aob diagnose --input ./my-agent` | Run 5 diagnostic analyzers |
| **Review** | `aob review --input ./my-agent` | Run 10 code review analyzers |
| **Scan** | `aob scan --input ./my-agent` | Security + PII scan |
| **Compliance** | `aob compliance --input ./my-agent` | Compliance audit (HIPAA/SOC2/GDPR) |
| **Patterns** | `aob patterns` | List all 60 patterns |
| **Costs** | `aob cost` | Cost tracking report |
| **Dashboard** | `aob dashboard` | 14-metric performance report |
| **Human Review** | `aob human-review --list` | List pending approval items |
| **Knowledge** | `aob knowledge-learn --source bigquery --project X` | Scan data sources |
| **Knowledge** | `aob knowledge-summary` | View discovered data ontology |
| **Knowledge** | `aob knowledge-apply --agent ./my-agent` | Inject data context into agent |

Install the CLI with:

```bash
pip install -e .    # From the AOB root folder
aob --help          # See all 16 commands
```

---

## Surgical Workflows � Use Any Phase Independently

AOB is modular by design. Every capability is available as an
independent, callable workflow � not just as part of the linear wizard.

### You Don't Have to Start at Phase 0

In a traditional wizard, you'd have to walk through all 10 phases even
if you just need one thing. AOB is different:

> **Every phase is a standalone entry point.** Jump to exactly what you
> need, skip what you don't.

| I want to... | Jump directly to | Skip everything else |
|-------------|-----------------|---------------------|
| Review my agent code | Phase 6 � Review | Phases 0-5, 7-9 |
| Add enterprise features to an existing agent | Phase 3, Step 3 � Enterprise Features | Phases 0-2, 4-9 |
| Generate tests for an agent I already built | Phase 8 � Testing | Phases 0-7, 9 |
| Package an agent for Docker | Phase 9 � Deployment | Phases 0-8 |
| Just understand my data sources | Phase 1, Step 3 � Data Sources | Everything else |
| Explore pattern options | Phase 2 � Ideation | Everything else |
| Scan code for PII | Phase 1, Step 4 � Constraints (PII section) | Everything else |

### How to Invoke a Specific Phase

Tell the AI which phase or step you want:

```
"Use AOB Phase 6 to review my agent code"
"Run AOB's Devil's Advocate on this design"
"Use step-03-enterprise.md to configure enterprise features for my existing agent"
"Help me with AOB data source discovery on my CSV files"
```

The AI loads only the step file(s) it needs and skips the rest.

---

## File Structure

```
.github/skills/aob-wizard/wizard-steps/                          ? You are here
+-- CAPABILITIES.md                    ? This file
+-- wizard-facilitator.md              ? Master instructions for the AI
+-- MODULE-INDEX.md                    ? Quick-lookup: module ? step file map
+-- project-yaml-schema.yaml           ? Full schema for project.yaml
+-- pressure-test-engine.md            ? AOB-powered pressure testing module
+-- 00-project-setup.md                ? Phase 0: Create project folder
+-- 01-discovery/                      ? Phase 1: Requirements (6 steps)
�   +-- step-01-init.md                    Workspace scan + first prompt
�   +-- step-02-understand.md              Deep-dive into the problem
�   +-- step-02b-exploration.md            Strategic brainstorming (recommended)
�   +-- step-03-data-sources.md            Data landscape + Knowledge Discovery
�   +-- step-04-constraints.md             Non-functional reqs + compliance
�   +-- step-05-confirm.md                 Summarize + confirm
+-- 02-ideation/                       ? Phase 2: Pattern selection (4 steps)
�   +-- step-01-options.md                 60 patterns presented
�   +-- step-02-decompose.md               Multi-agent role decomposition
�   +-- step-03-creative.md                Creative brainstorming techniques
�   +-- step-04-recommend.md               AI recommendation with rationale
+-- 03-architecture/                   ? Phase 3: Blueprint (7 steps)
�   +-- step-01-pattern.md                 Confirm pattern + LLM backend
�   +-- step-01b-frameworks.md             Framework & reliability selection
�   +-- step-02-tools.md                   Tools + integrations + data flow
�   +-- step-03-enterprise.md              Enterprise feature configuration
�   +-- step-04-input-validation.md        Input limits, rate limiting, dedup
�   +-- step-04b-support-agents.md         Validator/Evaluator/Guardian agents
�   +-- step-05-review.md                  Architecture review + HITL design
+-- 04-design/                         ? Phase 4: Agent config (2 steps)
�   +-- step-01-config.md                  AgentConfig YAML + system prompt + prompt externalization
�   +-- step-02-prompt-quality.md          Prompt quality gate before generation
+-- 05-generation/                     ? Phase 5: Code gen (1 step)
�   +-- step-01-generate.md                Generate 8 project files
+-- 06-review/                         ? Phase 6: Quality (3 steps)
�   +-- step-01-devils-advocate.md         Critical architecture review
�   +-- step-02-expert-panel.md            4-expert independent review
�   +-- step-03-iterate.md                 Fix findings + regenerate
+-- 07-documentation/                  ? Phase 7: Docs (1 step)
�   +-- step-01-docs.md                    Generate full documentation
+-- 08-testing/                        ? Phase 8: Test (1 step)
�   +-- step-01-test.md                    pytest + CSV harness + security tests
+-- 09-deployment/                     ? Phase 9: Deploy (1 step)
�   +-- step-01-deploy.md                  Docker / K8s / CI/CD / ZIP
+-- diagnose/                          ? Diagnose Mode: Enterprise Readiness (4 steps)
    +-- step-01-repo-scan.md               Repo discovery + framework detection
    +-- step-02-assessment.md              15-category assessment (150 criteria)
    +-- step-03-scorecard.md               Maturity scorecard + benchmark comparison
    +-- step-04-enhance.md                 Prioritized enhancement roadmap

# Process Enforcement (cross-platform, no installs needed)
.github/skills/aob-wizard/wizard-steps/
+-- templates/
�   +-- project-state.yaml             ? State file template (AI external memory)
+-- STATE-PROTOCOL.md                  ? 6-rule protocol for state file usage
+-- QUICK-REFERENCE.md                 ? Human quick reference (red flags + recovery)
+-- scripts/
    +-- validate.ps1                       Windows PowerShell validator
    +-- validate.sh                        Mac/Linux bash validator
.vscode/tasks.json                     ? Task runner (Validate Phase / All / Status)
```

---

## FAQ

**Do I need Python to use AOB?**
No. The wizard, reviews, scans, diagnostics, and code generation all
work through AI chat with zero Python. Python is only needed when you
want to *run* the generated agent.

**Do I need an API key?**
Not to design and generate agents. When you want to *run* the agent
for real, you'll need a Gemini API key (free from
[aistudio.google.com](https://aistudio.google.com/apikey)) or a GCP
project for Vertex AI. Generated agents include **mock mode** � they
work without an API key for testing.

**Can I use this with an existing agent?**
Yes. Use Surgical Mode � point the AI at your agent folder and ask
for a review, diagnostic, compliance audit, or security scan.

**What LLMs does it support?**
Gemini REST API (quickest start) and Vertex AI (enterprise). Through
Vertex AI, you can also use Claude, Llama, and Mistral models.

**What's the difference between the wizard and the CLI?**
Same capabilities, different interface. The wizard is conversational
(chat). The CLI is for scripting and automation (`aob diagnose`,
`aob review`, etc.). Both use the same `core/` library underneath.

**Can I resume a wizard session?**
Yes. The wizard saves progress to `project-state.yaml` (primary) and
`project.yaml` (backup). When you come back, the AI reads the state
file's `current_position` and `breadcrumbs` to resume exactly where
you left off. You can also run the validation task to see your progress.

**What AI models work with the wizard?**
The wizard works best with strong instruction-following models that support
file reading (tool use). **Recommended:** Claude 3.5 Sonnet, Claude Opus 4,
GPT-4o, Gemini 2.5 Pro. **Acceptable with nudging:** Claude 3 Haiku,
GPT-4 Turbo, Gemini 1.5 Flash. **Not recommended:** GPT-4.1, GPT-3.5,
and other cost-optimized models � they skip reading step files and produce
improvised stub output. See [`MODEL-REQUIREMENTS.md`](MODEL-REQUIREMENTS.md)
for the full compatibility guide with detailed tier explanations.

---

## Further Reading

| Document | What It Covers |
|----------|---------------|
| [INSTALL.md](../INSTALL.md) | Step-by-step setup, zero to chat in 5 minutes |
| [GETTING_STARTED.md](../docs/GETTING_STARTED.md) | Beginner-friendly walkthrough with real-world examples |
| [DEVELOPER_GUIDE.md](../docs/DEVELOPER_GUIDE.md) | Python API, CLI, architecture deep-dive |
| [MODULE-INDEX.md](MODULE-INDEX.md) | Quick-lookup: which core/ module is covered in which step file |
| [project-yaml-schema.yaml](project-yaml-schema.yaml) | Full field reference for project.yaml |
| [STATE-PROTOCOL.md](STATE-PROTOCOL.md) | How the AI uses project-state.yaml for persistent memory |
| [QUICK-REFERENCE.md](QUICK-REFERENCE.md) | Red flags, recovery commands, and validation instructions |

<!-- capability-index: v1-aob-ao -->
