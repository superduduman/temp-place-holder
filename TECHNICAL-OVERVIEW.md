# AOB Wizard — Technical Overview

> **A guardrailed, grounded, human-in-the-loop prompt orchestration framework for building enterprise AI agents.**

---

## What Problem Does This Solve?

Large Language Models (LLMs) are powerful in short conversations. In **extended multi-turn sessions** — the kind you need to design a production AI agent — they break down:

| Failure Mode | What Happens |
|---|---|
| **Drift** | The AI gradually forgets the original goal and wanders off-topic |
| **Hallucination** | The AI invents plausible-sounding but wrong patterns, criteria, or checklists |
| **Auto-advance** | The AI skips steps, assumes your answer, and races ahead without confirmation |
| **Improvisation** | The AI generates wizard steps from memory instead of reading the actual instructions |
| **Context loss** | In long sessions, early instructions fall out of the context window and stop influencing behavior |

The AOB Wizard solves all five using **only Markdown files** — no runtime code, no Python, no servers. The AI reads `.md` files as behavioral instructions and follows them like a script.

---

## System Classification

The AOB Wizard sits at the intersection of several established AI/LLM engineering disciplines:

**Primary classification:** Prompt-driven agent orchestration (also called *agentic prompt architecture* or *AI behavioral constraint framework*)

**Core concept:** You can orchestrate complex multi-step AI behavior using only structured Markdown files — no runtime code required. The AI's IDE (VS Code, Cursor, Claude Code) reads these files and constrains its behavior accordingly.

---

## Architecture: Three-Tier Loading Chain

The wizard uses **hierarchical prompt chaining** — a 3-layer architecture where each tier loads the next:

```
┌─────────────────────────────────────────────────────┐
│  TIER 1: IDE Bootstrap                              │
│  .github/agents/aob-wizard.md (Copilot)             │
│  .cursor/commands/aob-wizard.md (Cursor)             │
│  → 12-line file that force-loads the agent file      │
├─────────────────────────────────────────────────────┤
│  TIER 2: Agent Definition                           │
│  aob-wizard-agent.md                                │
│  → Persona, session rules, content integrity rules  │
│  → Persistent identity anchor for entire session    │
├─────────────────────────────────────────────────────┤
│  TIER 3: Step Files (34 files)                      │
│  00-project-setup.md                                │
│  01-discovery/step-01-init.md                       │
│  ... through 9 phases                               │
│  → Enterprise content, menus, quality gates         │
│  → Each file is self-enforcing                      │
└─────────────────────────────────────────────────────┘
```

**How it works:**

1. The IDE automatically reads **Tier 1** on startup (platform convention — `.github/agents/` for Copilot, `.cursor/commands/` for Cursor)
2. Tier 1 contains a single instruction: load and execute the **Tier 2** agent definition file
3. Tier 2 establishes the AI's persona, behavioral rules, and session contract, then directs it to load **Tier 3** — the wizard entry point (`WIZARD-START.md`)
4. From there, step files chain forward one at a time, each telling the AI which file to load next

The user never has to point the AI at anything — **the chain is self-bootstrapping**. They just open the folder and start talking.

**Industry term:** Hierarchical prompt chaining

---

## Anti-Drift Mechanisms

This is the core innovation. Seven interlocking techniques prevent the AI from going off-rails:

### 1. Halt Codes (Guardrails)

Six named conditions that force the AI to **stop and ask** instead of guessing:

| Code | Trigger | AI Must Say |
|---|---|---|
| `LOST` | Doesn't know which step to load next | *"I've lost track. What were we working on?"* |
| `SKIP` | About to skip a phase/step | *"I'm about to skip {step}. Is that intentional?"* |
| `EARLY` | Suggesting patterns before Discovery is done | *"I haven't finished understanding your requirements."* |
| `CODE` | Writing code before Phase 5 | *"I shouldn't be writing code yet."* |
| `CORE` | About to browse source files | *"I don't need the source code — the step file has what I need."* |
| `DRIFT` | Conversation left the wizard entirely | *"We've drifted. Want to get back on track?"* |

**Industry term:** Guardrails

### 2. Response Anchoring

Every response must begin with the current wizard position:

```
📍 Phase 1 — Discovery > Step 2: Strategic Exploration
```

This forces **positional awareness** — the AI can't lose track of where it is if it's required to state its location in every message.

**Industry term:** Structured prompting

### 3. Proof-of-Read Protocol

When loading a new step file, the AI's first line must quote Rule 1 from that file verbatim:

```
READING: step-02-understand.md -- Rule 1: Start response with: ...
```

This is **unfakeable** — each file has a unique Rule 1 that can only be quoted if the AI actually loaded and parsed the file. Without this line, the AI is improvising from memory.

**Industry term:** Verification protocol / grounding attestation

### 4. MUST PRESENT Markers

Curated content blocks (pattern tables, compliance checklists, framework comparisons) are tagged:

> **MUST PRESENT** — Show this content to the user in full.

The AI cannot summarize, abbreviate, or substitute with its own generic knowledge. This protects the wizard's **knowledge advantage** — the 60 patterns, 150 assessment criteria, and compliance rules are curated expertise that LLM training data cannot replicate reliably.

**Industry term:** Knowledge grounding / curated retrieval (same concept as RAG, but file-based)

### 5. Anti-Improvisation Rule

An explicit ban on generating wizard steps from memory:

> The phase overview is a TABLE OF CONTENTS, not the instructions. Each step file contains hundreds of lines of structured guidance that cannot be reproduced from a 5-word summary. If you are producing output without having read the current step file, STOP.

**Industry term:** Hallucination mitigation

### 6. Master Rule (Recency Bias Exploit)

Every step file ends with a behavioral reinforcement block:

> *"Follow THIS file. Present content FROM this file. Never improvise."*

LLMs give disproportionate weight to instructions at the **end** of their context window (recency bias). By placing the strongest behavioral anchor last, the wizard exploits this bias to keep the AI aligned.

**Industry term:** Primacy-recency optimization

### 7. Self-Enforcing Headers

Every step file opens with three defense layers:

1. **SESSION RULES** — Universal behavioral rules (state file, proof of read, follow the file, scope)
2. **MANDATORY EXECUTION RULES** — File-specific rules with Rule 0 (proof of read) and Rules 1-N
3. **SYSTEM FAILURE block** — Explicit list of mistakes to avoid, framed as failures not suggestions

These repeat in every file so that even if the AI lost context from previous turns, **each file re-establishes the full behavioral contract from scratch**.

**Industry term:** Defensive prompting / context window resilience / stateless re-anchoring

---

## State Persistence

A `project-state.yaml` file acts as **external memory**, surviving across conversation sessions:

```yaml
current_position:
  phase: 1
  step: 2
  step_file: "01-discovery/step-02-exploration.md"
  status: active

breadcrumbs:
  - timestamp: "2026-03-30T14:22:00Z"
    step: "step-01-init"
    key_decisions: ["Agent type: reasoning", "Domain: customer support"]
    outputs_produced: ["requirements.md"]

phase_gates:
  discovery:
    requirements_captured: true
    data_sources_identified: false

decisions:
  agent_type: reasoning
  compliance_level: standard
  framework: langchain
```

The AI is **required to read this file before every response** and trust it over its own context window. This solves the "forgot where we were" problem that makes long multi-turn sessions unreliable.

When a user says "pause" and comes back hours (or days) later in a new conversation, the AI reads the state file and picks up exactly where they left off.

**Industry term:** Stateful agent memory / external context persistence

---

## Human-in-the-Loop Control

The wizard enforces an explicit confirmation gate at every decision point. The AI **cannot advance** until the user confirms with `[C]`.

Three sub-rules make this airtight:

| Rule | Meaning |
|---|---|
| *"Has seen" is NOT confirmation* | Showing the user information doesn't count as approval |
| *AI judgment is NOT confirmation* | The AI cannot decide the user is "satisfied" or "confident" |
| *Passive conditions are NOT gates* | "When complete" means "when the user explicitly said [C]", not when the AI thinks it's done |

**Industry term:** Human-in-the-loop (HITL) orchestration

---

## Tiered Decision Scaffolding

Not all decisions deserve the same weight. Every stop point is classified:

| Tier | When Used | Options Presented |
|---|---|---|
| **Tier 1 — Major** | Architecture, pattern, framework choices that reshape everything downstream | `[REC]` Recommendation, `[ASK]` Q&A, `[PT]` Pressure Test, `[P]` Pause |
| **Tier 2 — Secondary** | Config, tooling, security choices within the chosen architecture | `[REC]` Recommendation, `[ASK]` Q&A, `[P]` Pause |
| **Tier 3 — Confirmation** | Summaries, phase transitions, acknowledgments | *"Tell me what you'd prefer."* |

This prevents **choice fatigue** on trivial decisions while ensuring major architectural choices get full scrutiny — including an optional pressure test where the AI challenges the user's choice before they commit.

**Industry term:** Structured decision scaffolding

---

## Content Integrity: The Enterprise Knowledge Layer

The wizard is not just a conversation framework — it carries **codified enterprise knowledge** that gives it capabilities beyond what a bare LLM can provide:

| Content | Scale |
|---|---|
| Workflow patterns | 60 patterns across 6 categories (Foundation, System, Advanced, Agent, Protocol, Prompt Engineering) |
| Enterprise assessment | 150 criteria across 15 categories with maturity classification |
| Compliance checklists | HIPAA, SOC2, GDPR — rule-by-rule coverage |
| Framework comparisons | LangChain vs Google ADK vs raw Python — detailed trade-off matrices |
| Quality rubrics | Prompt quality, architecture review, security scanning |

This content is **grounded** — delivered from curated files, not generated from LLM training data. The `MUST PRESENT` marker system ensures verbatim delivery.

**Industry term:** Knowledge grounding / curated retrieval

---

## Full Technique Glossary

| AOB Wizard Technique | Industry Term |
|---|---|
| 3-tier loading chain (IDE → agent → step files) | Hierarchical prompt chaining |
| Step files with instructions the AI follows | Structured prompting / prompt templating |
| MUST PRESENT markers (use this content, not your training data) | Grounding (file-based, same concept as RAG) |
| Halt codes (LOST, SKIP, DRIFT, etc.) | Guardrails |
| Never auto-advance, user must confirm `[C]` | Human-in-the-loop (HITL) |
| `project-state.yaml` as external memory | Stateful agent memory / external context persistence |
| Proof-of-read (quote Rule 1 to prove you loaded the file) | Verification protocol / grounding attestation |
| Master Rule at end of every file | Primacy-recency optimization |
| Self-enforcing headers that repeat rules in every file | Defensive prompting / self-healing prompts |
| SESSION RULES re-establishing the contract each file | Context window resilience / stateless re-anchoring |
| Scope restriction (never read `core/`, never write code before Phase 5) | Role-based access control (RBAC) for prompts |
| Tiered decision footers | Structured decision scaffolding |
| Anti-improvisation rule | Hallucination mitigation |
| Content integrity (curated patterns, checklists) | Knowledge grounding / curated retrieval |

---

## The 10-Phase Wizard Flow

When used in full "New Project" mode, the wizard walks through 34 steps across 10 phases:

```
  YOU DESCRIBE  →  AI ASKS QUESTIONS  →  AI BUILDS EVERYTHING
       │                  │                       │
  "I need an          Discovery               Code, tests,
   agent that..."     Architecture             docs, Docker,
                      Design choices           CI/CD — done
```

| # | Phase | What Happens |
|---|---|---|
| 0 | **Setup** | Create project folder, name it, set goals |
| 1 | **Discovery** | Understand requirements, data sources, constraints — deep interactive exploration |
| 2 | **Ideation** | Explore 60 patterns, decompose multi-agent systems, recommend approach |
| 3 | **Architecture** | Select LLM backend, framework, tools, enterprise features, input validation |
| 4 | **Design** | Build agent config YAML + system prompt with quality gate |
| 5 | **Generation** | Create all project files (code, config, utils) |
| 6 | **Review** | Devil's Advocate critique + 4-expert panel (Security, Performance, UX, Compliance) |
| 7 | **Documentation** | Generate comprehensive docs (README, architecture, compliance, API) |
| 8 | **Testing** | pytest suite + CSV-driven test harness + security tests |
| 9 | **Deployment** | Package for production: Docker, Kubernetes, GitHub Actions CI, or ZIP |

The wizard also supports **Diagnose** mode (15-category enterprise assessment of existing code) and **Surgical** mode (jump to any single capability).

---

## Summary

The AOB Wizard is a **behavioral constraint framework for LLMs** implemented entirely in Markdown. It combines:

- **Prompt chaining with guardrails** — steps chain forward, halt codes prevent drift
- **Grounded generation** — AI uses curated files, not training data
- **Human-in-the-loop orchestration** — user confirms every gate

No runtime code. No servers. No Python required. Just structured Markdown files that turn any capable LLM into a guided enterprise agent architect — and keep it on-rails through 34+ steps of conversation.
