# Phase 7 — Documentation: Step 1 — Generate Docs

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
> `READING: step-01-docs.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 7 — Documentation > Step 1: Generate Docs`
> 2. Generate ALL 5 documentation files specified in this file
> 3. Actually CREATE the files — do not just describe them (Rule 8)
> 4. Show the user what was generated and let them review
> 5. Do NOT open `core/` Python files
> 6. STOP and WAIT for user review before offering next steps
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Generating fewer than 5 doc files
> - ❌ Describing docs without creating them (Rule 8 violation)
> - ❌ Skipping the runbook generation
> - ❌ Auto-advancing to Testing without user confirmation
> - ❌ Creating thin placeholder docs instead of substantive content
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Generate comprehensive documentation for the agent.
> This is mostly automatic but the user should review and confirm.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/wizard/__init__.py` → `_handle_documentation()` — LLM-powered
>   doc generation producing README, API docs, and compliance preview.
>
> - `core/governance/prompt_governance.py` → `PromptGovernance`:
>   - `PromptVersion` model (5 fields): `template_id`, `version_hash`
>     (SHA-256), `text`, `registered_at` (ISO datetime), `metadata` (Dict)
>   - Methods:
>     - `register_prompt(template_id, text)` → creates version record
>     - `get_prompt(template_id)` → latest version text
>     - `get_version_record(template_id)` → full `PromptVersion`
>     - `list_versions(template_id)` → all versions for a template
>     - `list_templates()` → all registered template IDs
>     - `diff(template_id, hash_a, hash_b)` → text diff between versions
>   - Persistence: `_persist_path`, `_save()`, `_load()` — JSON file
>   - If enabled, auto-registered by `BaseAgent` in step 2 of run()
>
> - `core/templates/agent_generator.py` → `AgentGenerator` already
>   generates a basic `README.md` — this step ENHANCES it with:
>   - Architecture diagram (text-based)
>   - Full configuration reference (all Settings fields)
>   - Tool usage examples
>   - Troubleshooting guide
>
> - `core/security/security_agent.py` → `SecurityAgent`:
>   - For COMPLIANCE.md: list which rules are active (HIPAA/SOC2/GDPR)
>   - Include PII handling procedures
>   - Document audit trail requirements
>
> - `core/testing/csv_harness.py` → `CSVTestHarness`:
>   - Document the CSV test file format in docs
>   - Include example test cases for the agent

---

## Instructions

### 1. Generate documentation

Create or update these docs in the agent directory:

```
I'm generating documentation for your agent. This includes:

📄 **README.md** (enhanced from generated version)
   - What the agent does (from Ideation summary)
   - Architecture overview with flow diagram
   - Setup instructions (env vars, dependencies)
   - How to run the agent
   - Configuration reference (all Settings fields)
   - Tool reference (what each tool does)
   - Troubleshooting FAQ

📄 **docs/ARCHITECTURE.md**
   - Workflow pattern explanation with diagram
   - Data flow description
   - Enterprise feature configuration
   - Integration points

📄 **docs/API.md** (for agents with external interfaces)
   - Input format with examples
   - Output format with examples
   - Error codes and handling
   - Rate limits (if applicable)

📄 **docs/COMPLIANCE.md** (if compliance level ≥ standard)
   - Compliance level: {level}
   - Active rule set: {HIPAA/SOC2/GDPR if enterprise}
   - PII handling: {how PII is detected and redacted}
   - Safety monitoring: {what's blocked}
   - Audit trail: {what's logged and where}
   - Human review: {workflow if enabled}
   - Prompt governance: {version tracking if enabled}

📄 **docs/TESTING.md**
   - How to run the test suite
   - CSV test harness format
   - How to add new test cases
   - Mock mode for development

📄 **operations/RUNBOOK.md** *(if ops_runbook enabled)*
   - Startup & initialization commands
   - Monitoring: structured log fields, trace file locations
   - Alert rules table, escalation paths
   - Health check CLI and exit codes
   - Common issues & troubleshooting matrix
   - Environment variables reference
   - Rollback & recovery procedures
```

### 2. Present the generated docs

```
Documentation generated! Here's a preview:

---
# {Agent Name}

{One-paragraph description from the system prompt}

## Architecture

  {Pattern name} pattern:
  {Text-based flow diagram of the workflow}

## Quick Start

  1. Install dependencies: `pip install -r requirements.txt`
  2. Copy `.env.example` to `.env` and add your {backend} credentials
  3. Run: `python {agent_name}.py`

## Configuration

  | Setting | Default | Description |
  |---------|---------|-------------|
  {table of key settings from config.yaml}
---

The full docs are in your agent's `docs/` folder. Want to:
  [C]  Continue to testing
  [P]  Pause — save progress and pick up later
  [RV] Review the full documentation
  [E]  Edit something in the docs
  [S]  Skip to deployment
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentPhase: "testing"
  currentStep: 1
  completedPhases: ["discovery", "ideation", "architecture", "design", "generation", "review", "documentation"]
  decisions:
    docsGenerated: true
    docsGeneratedAt: "{ISO date}"
    docsFiles:
      - "agents/{name}/README.md"
      - "agents/{name}/docs/ARCHITECTURE.md"
      - "agents/{name}/docs/API.md"
      - "agents/{name}/docs/COMPLIANCE.md"
      - "agents/{name}/docs/TESTING.md"
```

Save docs in `agents/{agent-name}/docs/` and update `agents/{agent-name}/README.md`.

---

## ➡️ Next Step

> 🛑 **STOP and WAIT.** Show the user the generated docs and let them
> review before offering next steps.

1. Ask: *"Docs are ready! Would you like me to generate tests for your agent?"*
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
   - **[A] Yes, generate tests** → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/08-testing/step-01-test.md` — do NOT proceed from memory
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
   - **[B] Skip to deployment** → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/09-deployment/step-01-deploy.md` — do NOT proceed from memory
   - **[C] I'm done** → Summarize project and update `project.yaml` → `status: complete`

> **MENU LOOP:** If the user asks a question instead of choosing an option,
> answer their question using content from THIS file, then re-present the
> same menu options. Do not advance until the user makes an explicit choice.

> 🛑 **STOP and WAIT** for the user to choose [A]-[C].  [P] Pause

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
