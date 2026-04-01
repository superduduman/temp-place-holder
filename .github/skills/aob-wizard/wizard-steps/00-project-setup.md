# Phase 0: Project Setup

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
> `READING: 00-project-setup.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Confirm the user chose [N] New Project from WIZARD-START.md
> 2. Present this phase's content — project naming, folder creation
> 3. Do NOT discuss agent types, patterns, or architecture yet
> 4. Do NOT read `core/` source files — use the module references below
> 5. Start your response with: `📍 Phase 0 — Project Setup`
> 6. STOP and WAIT after asking for the project name
> 7. **MUST create `project.yaml` with the full template** (see Step 5
>    below). Do NOT just create an empty folder — the YAML file is
>    required for all subsequent phases.
> 8. **MUST copy `.github/skills/aob-wizard/wizard-steps/templates/project-state.yaml`** into the
>    project folder (see Step 5b below). This is the state tracking file
>    that persists your memory across sessions.
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Jumping to Discovery questions before the project folder exists
> - ❌ Creating just a folder without `project.yaml` inside it
> - ❌ Forgetting to copy `project-state.yaml` into the project folder
> - ❌ Asking about patterns or LLM providers at this stage
> - ❌ Opening Python files in `core/`
> - ❌ Skipping the project name question
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **FOR AI FACILITATORS:** Present this phase with a clear banner:
>
> ```
> ═══════════════════════════════════════════════════════════════════
>    🚀 PHASE 0 — PROJECT SETUP
> ═══════════════════════════════════════════════════════════════════
>
> Let's create a dedicated folder for your new agent project.
>
> Estimated time: ~2 minutes | You can pause anytime with [P]
>
> ───────────────────────────────────────────────────────────────────
> ```

> **Purpose:** Create a project folder to organize this agent-building
> session. Every project gets its own folder so the user can work on
> multiple agent projects without mixing them up.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/wizard/__init__.py` → `WizardPhase` enum (10 phases),
>   `WizardContext` (session state), `WizardEngine.create_session()`
>   for in-memory session tracking.
> - `core/config.py` → `Settings` — all environment-variable-driven
>   config fields. The project.yaml mirrors these fields so the wizard
>   captures them early.
> - `core/models/agent_models.py` → `AgentType` (6 types),
>   `WorkflowPattern` (8 patterns), `ComplianceLevel` (3 levels),
>   `AgentConfig` (full schema). These enums are embedded below so you
>   can reference them without Python.

---

## Quick Reference — AOB Enums

These are the **actual values** from the codebase. Use them verbatim
when populating `project.yaml` and when presenting options later.

### Agent Types (`core/models/agent_models.py → AgentType`)

| Value              | Plain-English        | Typical Use                          |
|--------------------|----------------------|--------------------------------------|
| `reasoning`        | Thinker              | Complex analysis, logic, decisions   |
| `data_processing`  | Data Cruncher        | ETL, transformation, aggregation     |
| `research`         | Researcher           | Multi-source gathering, synthesis    |
| `analysis`         | Analyst              | Insights, statistics, reporting      |
| `knowledge`        | Knowledge Builder    | Data discovery, ontology, cataloguing|
| `custom`           | Custom               | Anything that doesn't fit above      |

### Workflow Patterns (`core/models/agent_models.py → WorkflowPattern`)

| Value              | Name              | Complexity |
|--------------------|-------------------|------------|
| `prompt_chaining`  | Prompt Chaining   | Low        |
| `routing`          | Routing           | Medium     |
| `parallelization`  | Parallelization   | Medium     |
| `reflection`       | Reflection        | Medium     |
| `tool_calling`     | Tool Calling      | Medium     |
| `planning`         | Planning          | High       |
| `multi_agent`      | Multi-Agent       | High       |
| `react`            | ReAct             | High       |

(46 additional patterns exist in `core/patterns/__init__.py` — these 8
are the foundation set used for code generation.)

### Compliance Levels (`core/models/agent_models.py → ComplianceLevel`)

| Value        | What it enables                                       |
|--------------|-------------------------------------------------------|
| `basic`      | Safety checks, cost tracking, structured logging      |
| `standard`   | + PII redaction, output classification, retry engine  |
| `enterprise` | + HIPAA/SOC2/GDPR rules, human-in-loop, audit trail  |

### LLM Backends (`core/config.py → LLMBackend`)

| Value          | Auth Method           | Best For                         |
|----------------|-----------------------|----------------------------------|
| `gemini_rest`  | API key (env var)     | Quick start, prototyping, solo   |
| `vertex_ai`    | GCP service account   | Enterprise, team, production     |

---

## What to Do

### Step 1 — Scan the workspace

Before asking anything, **silently** scan the user's workspace for:

| Look For                    | Why                                     |
|-----------------------------|-----------------------------------------|
| `aob-projects/*/project.yaml` | Existing AOB projects to resume       |
| `*.py`, `*_agent.py`       | Existing agent code to learn from       |
| `config.yaml`, `.env`      | Existing configuration                  |
| `*.csv`, `*.json`, `*.parquet` | Data files the agent might use       |
| `requirements.txt`, `pyproject.toml` | Python dependencies             |
| `README.md`, `docs/`       | Documentation that explains the project |
| `.knowledge/`              | Existing Knowledge Agent ontology data  |

> 📝 **Note:** If you find a `.knowledge/` folder, the user has already
> used the Knowledge Agent (`core/knowledge/knowledge_agent.py`). Load
> the ontology summary via `KnowledgeAgent.get_prompt_context()` and
> mention it: "I see you've already catalogued some data sources."

### Step 2 — Check for existing projects

Look for `aob-projects/` folder. If it exists, check for `project.yaml`
files inside sub-folders.

**If existing projects are found:**

```
I found these existing AOB projects:

  1. "{name}" — started {date}, currently at {phase} (step {step})
  2. "{name}" — started {date}, completed ✓

Would you like to:
  [RS] Resume an existing project (tell me which number)
  [N]  Start a new project
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

**If resuming:** Read the project's `project.yaml` to restore state.
Summarise what was decided previously, then jump to the phase/step
indicated by `currentPhase` and `currentStep`.

**If no projects exist, or user wants a new one:** Continue to Step 3.

### Step 3 — Understand the project intent

> 🛑 **Do NOT ask for a "project name" yet.** First, understand what the
> user wants to build. The project name will come naturally.

Ask the user to describe their project in their own words:

```
Before we dive in, tell me in a sentence or two:
What's the big picture? What problem are you trying to solve, or what
do you want this agent to do?

(Don't worry about technical details yet — we'll get to those. Just
the high-level goal.)
```

**Listen for these signals (save them for later phases):**

| Signal Type       | Examples                                      | Maps To                |
|-------------------|-----------------------------------------------|------------------------|
| Domain            | Healthcare, finance, support, analytics       | ComplianceLevel choice |
| Core action       | Route, analyze, summarize, monitor, extract   | AgentType choice       |
| Data sources      | BigQuery, CSV, APIs, databases                | Knowledge Agent usage  |
| Scale hints       | "millions of records", "real-time", "batch"   | Pattern choice         |
| Compliance hints  | HIPAA, SOC2, GDPR, PII, PHI                  | ComplianceMode choice  |
| Team hints        | "just me", "my team", "our org"               | LLMBackend choice      |

```
─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT** for their response.

If their response mentions workspace files you scanned in Step 1,
connect the dots: "I noticed you have `data/customers.csv` — is that
related to what you're describing?"

### Step 4 — Suggest a project name

Based on what they described, suggest a project name:

```
Based on what you've told me, I'd call this project:
  "{suggested-name}"

This will be the folder name where all your agent files live.
Sound good, or would you prefer a different name?
  [C] Use this name
  [P] Pause — save progress and pick up later
  [A] I have a different name in mind
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

**Naming rules:**
- Lowercase, hyphens instead of spaces
- Short but descriptive (2-4 words)
- Based on the user's intent, not technical implementation
- Valid as a Python module name when underscored

### Step 5 — Create the project folder

> **OVERWRITE PROTECTION — MANDATORY CHECK.**
> Before creating the folder, check if `aob-projects/{project-name}/`
> already exists. If it does:

```
⚠️ A project named "{project-name}" already exists!

   Location: aob-projects/{project-name}/
   Status: {read project.yaml status, or "unknown"}
   Created: {read project.yaml createdAt, or "unknown"}

What would you like to do?
  [R] Resume this project (pick up where it left off)
  [B] Back up and create new (renames existing to {project-name}-backup-{date})
  [O] Overwrite (⚠️ deletes existing project permanently)
  [N] Choose a different name

─── Always Available ────────────────────────────────────
[ASK] I have questions about this
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Never silently overwrite an existing project.

Once the name is confirmed (and no conflict, or conflict resolved), create the project structure:

```
aob-projects/{project-name}/
├── project.yaml
├── project-state.yaml
├── discovery/
├── design/
├── agents/
├── review/
└── docs/
```

**Create `project.yaml` with this content** (then see Step 5b for `project-state.yaml`):

```yaml
# AOB Project Configuration
# Auto-generated by AOB Wizard — tracks your agent-building progress.
# You can edit this file manually, but the wizard will also update it.
# Schema: .github/skills/aob-wizard/wizard-steps/project-yaml-schema.yaml

# ── Project Metadata ────────────────────────────────────────
project:
  name: "{project-name}"                 # kebab-case folder name
  description: "{One-sentence description from the user}"
  createdAt: "{current ISO 8601 date}"
  updatedAt: "{current ISO 8601 date}"
  systemType: "single_agent"             # single_agent | multi_agent (set after Discovery)

# ── Wizard State ────────────────────────────────────────────
wizard:
  currentPhase: "discovery"              # current phase name
  currentStep: 1                         # step number within phase
  completedPhases: []
  startedAt: "{current ISO 8601 date}"
  lastActivity: "{current ISO 8601 date}"

# ── Phase 1: Discovery (populated in Phase 1) ──────────────
discovery:
  userDescription: ""                    # raw user input from step-01
  agentGoal: ""                          # extracted purpose
  signals:
    agentTypeHints: []                   # e.g. ["reasoning", "data_processing"]
    patternHints: []                     # e.g. ["routing", "tool_calling"]
    complianceHints: []                  # e.g. ["hipaa", "pii"]
    toolHints: []                        # e.g. ["bigquery", "web_search"]
  dataSources: []                        # [{type, name, description, sensitivity, piiPresent}]
  constraints:
    llmBackendPreference: ""             # gemini_rest | vertex_ai | none
    complianceRequirements: []           # e.g. ["hipaa", "soc2", "gdpr"]
    budgetConstraint: null               # $/month or null
    timelineUrgency: ""                  # prototype | production | critical
    deploymentTarget: ""                 # local | docker | kubernetes | cloud_run
  discoveryConfirmedAt: ""

# ── Phase 2: Ideation (populated in Phase 2) ────────────────
ideation:
  agentType: ""                          # reasoning | data_processing | research | analysis | knowledge | custom
  workflowPattern: ""                    # prompt_chaining | routing | parallelization | etc.
  patternId: ""                          # PATTERN-001 through PATTERN-047
  patternComplexity: ""                  # low | medium | high
  enhancementLayers: []                  # e.g. ["PATTERN-014", "PATTERN-033"]
  recommendedPatterns: []                # [{patternId, score, reasoning}]
  creativeTechnique: ""                  # scamper | six_hats | five_whys | etc. | skipped
  keyInsights: []
  ideationConfirmedAt: ""

# ── Phase 3: Architecture (populated in Phase 3) ────────────
architecture:
  llmBackend: ""                         # gemini_rest | vertex_ai
  modelName: ""                          # e.g. gemini-2.5-flash-exp
  gcpProjectId: ""
  gcpLocation: ""
  temperature: 0.7
  maxTokens: 8192
  frameworkChoice: "langchain"           # langchain | google_adk | raw_rest | mix
  workflowEngine: "langgraph"            # langgraph | langchain_lcel | adk_workflow | custom
  outputParsing: "pydantic_parser"       # pydantic_parser | structured_output | json_manual | none
  resilienceStrategy: "both"             # tenacity | builtin_retry | both | none
  memoryStrategy: "conversation_buffer"  # conversation_buffer | … | none
  enableCircuitBreaker: true
  tools:
    builtin: []
    custom: []
  complianceLevel: ""                    # basic | standard | enterprise
  features:
    safetyMonitor: true
    piiRedaction: false
    costTracking: false
    retry: true
    humanReview: false
    memory: false
    operationalTooling:
      alerting: { enabled: true, channels: ["log"] }
      structuredLogging: { enabled: true }
      tracing: { enabled: true, backend: "jsonl" }
      healthCheck: { enabled: true }
      runbook: { enabled: true }
  supportAgents:
    validator: { enabled: false, checks: [], behaviour: "inform" }
    evaluator: { enabled: false, criteria: [], logScores: false, behaviour: "inform" }
    guardian: { enabled: false, checks: [], behaviour: "inform" }
  humanReview:
    enabled: false
    reviewPoints: []
    defaultDestination: "file"
  architectureConfirmedAt: ""

# ── Phase 4: Design (populated in Phase 4) ──────────────────
design:
  agentName: ""                          # snake_case, e.g. ticket_router
  className: ""                          # PascalCase, e.g. TicketRouter
  description: ""
  systemPrompt: ""
  toolDefinitions: []                    # [{name, description, parameters}]
  promptManagement:
    storage: "inline"                    # external | inline
    includeFewShotFiles: false
    promptDir: "prompts"
  designConfirmedAt: ""

# ── Remaining phases populated automatically ─────────────────
generation: {}
review: {}
documentation: {}
testing: {}
deployment: {}
projectComplete: false
```

### Step 5b — Copy the state tracking file

**Copy `.github/skills/aob-wizard/wizard-steps/templates/project-state.yaml`** into the project folder
as `aob-projects/{project-name}/project-state.yaml`.

Then populate the header fields:

```yaml
project:
  name: "{project-name}"
  description: "{user's stated goal from Step 3}"
  created: "{current ISO 8601 date}"
  mode: "new"                    # or "existing" if resuming
  model_used: "{your model name}"

current_position:
  phase: 0
  phase_name: "project-setup"
  step: 5
  step_file: "00-project-setup.md"
  status: "in-progress"
```

Leave all other sections at their template defaults — they will be
populated as the wizard progresses.

> **This file is your external memory.** You MUST update it after every
> step. See `.github/skills/aob-wizard/wizard-steps/STATE-PROTOCOL.md` for the full protocol.

### Step 6 — Preview the journey

Tell the user what's ahead:

```
Project "{project-name}" is set up! Here's what we'll work through together:

  Phase 1 · Discovery     — I ask questions to understand your needs (5-10 min)
  Phase 2 · Ideation      — We explore agent types and patterns
  Phase 3 · Architecture  — We pick tools, backend, and enterprise features
  Phase 4 · Design        — We craft the agent's config and system prompt
  Phase 5 · Generation    — I generate the code (automatic)
  Phase 6 · Review        — Devil's Advocate + Expert Panel critique
  Phase 7 · Documentation — Auto-generated docs
  Phase 8 · Testing       — Auto-generated test cases
  Phase 9 · Deployment    — Packaging and deploy instructions

We can pause at any time and resume later — your progress is saved
in project.yaml.

Ready to start Discovery?
  [C] Let's go
  [PT] Challenge setup choices before moving on
  [P] Pause — save progress and pick up later
  [A] Wait, I have questions first
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT** for user confirmation before proceeding to
> Phase 1.

---

## ➡️ Next Step

When the user confirms `[C] Let's go`:

1. **Present a completion banner:**
   ```
   ✅ PHASE 0 COMPLETE — Project Setup

   Project created: aob-projects/{project-name}/
   Progress saved to: project.yaml

   ───────────────────────────────────────────────────────────────────
   ```

2. Save `project.yaml` to `aob-projects/{project-name}/project.yaml` with:
   ```yaml
   wizard:
     currentPhase: "discovery"
     currentStep: 1
     lastActivity: "{current ISO 8601 date}"
   ```
3. **Update `project-state.yaml`** in the project folder:
   - Set `project.name` to the project name
   - Set `project.description` to the user's stated goal
   - Set `project.created` to the current ISO date
   - Set `current_position` to `phase: 1, phase_name: discovery, step: 1`
   - Set `phase_gates.phase_0.status` to `passed`
   - Add a breadcrumb for Phase 0 completion

3. **Announce the phase transition with a banner:**
   ```
   ═══════════════════════════════════════════════════════════════════
      🚀 PHASE 1 — DISCOVERY
   ═══════════════════════════════════════════════════════════════════

   Now let's understand what you're building. I'll ask questions about:

     1️⃣ What your agent does (requirements)
     2️⃣ Operational needs (strategic exploration)
     3️⃣ Data sources (what data it works with)
     4️⃣ Constraints (compliance, budget, timeline)

   Estimated time: 15–25 minutes | You can pause anytime with [P]

   ───────────────────────────────────────────────────────────────────
   ```

>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
4. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/01-discovery/step-01-init.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise Discovery.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
