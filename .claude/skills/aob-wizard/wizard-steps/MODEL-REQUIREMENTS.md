# AOB — AI Model Compatibility Guide

> **Which AI models work with the AOB wizard?** Not all models are equal.
> AOB's wizard is a complex, multi-phase instruction-following system
> that demands specific capabilities from the AI model running it. This
> document explains what's needed and which models work best.

---

## Quick Answer

| Tier | Models | Verdict |
|------|--------|---------|
| **Recommended** | Claude 3.5 Sonnet, Claude 3 Opus, Claude Opus 4, GPT-4o, Gemini 1.5 Pro, Gemini 2.5 Pro | Full wizard works as designed |
| **Acceptable** | Claude 3 Haiku, GPT-4 Turbo, Gemini 1.5 Flash, Gemini 2.5 Flash | Works with occasional re-prompting; may need nudges to read files |
| **Not Recommended** | GPT-4.1, GPT-4.1 mini, GPT-4.1 nano, GPT-3.5, older/smaller models | Will improvise instead of following instructions; produces stub output |

> **The #1 failure mode with weak models:** The model reads the phase
> summary table in WIZARD-START.md and uses that as "the plan" — it
> never actually reads the individual step files. The result is
> improvised, surface-level output that misses 80%+ of the wizard's
> guidance.

---

## Why Model Choice Matters

AOB's wizard is **not a simple chatbot**. It's a 34-file, ~16,000-line
instruction system where each step file contains:

- Detailed assessment criteria (not just summaries)
- Specific code templates with exact field references
- Quality gates with numeric thresholds
- Branching logic based on user choices
- Enterprise feature configurations with 30+ toggleable settings

The AI model must **actually read each step file** and follow its
instructions precisely. Models that skip file reading and improvise
from the phase overview will produce output that scores 1–3 out of 10
on the wizard's own quality gates.

---

## Minimum Model Requirements

### Must-Have Capabilities

| Capability | Why It's Required | How to Test |
|-----------|------------------|-------------|
| **Tool-use / file reading** | Wizard files are loaded on demand — the model must open and read `.md` files when instructed | Ask it to "read file X and tell me the first heading" |
| **Instruction following** | Each step file has MANDATORY EXECUTION RULES that must be obeyed literally | Give it 5 numbered instructions and check if all 5 are followed |
| **Long context window (≥64K tokens)** | Individual step files can be 1,000–1,700 lines; the model must hold the current step + project context | Check the model's published context window |
| **Multi-turn consistency** | The wizard runs 20–40+ turns; the model must maintain context across the entire session | Run a 15-turn conversation and check if early instructions are still followed |
| **Structured output** | The wizard generates YAML configs, code files, and scored rubrics with specific formats | Ask it to generate a YAML file with 10+ fields and check accuracy |

### Nice-to-Have Capabilities

| Capability | Benefit |
|-----------|---------|
| **200K+ context window** | Reduces risk of early instructions falling out of context |
| **Strong code generation** | Better quality generated agent code in Phase 5 |
| **System prompt adherence** | Better compliance with `.cursorrules` / `copilot-instructions.md` |

---

## Model Tier Details

### Tier 1 — Recommended (Full Wizard)

These models reliably:
- Read every step file when instructed
- Follow MANDATORY EXECUTION RULES without skipping any
- Produce complete output matching template specifications
- Maintain wizard state across 20–40+ conversation turns
- Pass the wizard's own quality gates (≥7.0/10 prompt quality score)

**Best experience:**
- Claude 3.5 Sonnet / Claude Opus 4 — excellent instruction following, reads files carefully
- GPT-4o — strong tool use, follows multi-step instructions well
- Gemini 2.5 Pro — large context window, good structured output

### Tier 2 — Acceptable (With Nudging)

These models can complete the wizard but may need:
- Explicit reminders to "read the step file before answering"
- Occasional re-prompting when they skip a quality gate
- Manual intervention if they try to auto-advance past STOP points

**Common issues:**
- May summarize instead of following step-by-step instructions
- May skip optional-but-recommended steps (Strategic Exploration, Creative Techniques)
- May produce shorter output than templates specify

### Tier 3 — Not Recommended

These models consistently fail because they:
- **Do not read step files** — they improvise from the phase overview table
- **Ignore MANDATORY EXECUTION RULES** — they produce output that looks plausible but skips 80%+ of the actual criteria
- **Cannot hold wizard context** — instructions from early turns are forgotten
- **Produce stub output** — empty function bodies, placeholder text, missing files

---

## Case Study: GPT-4.1 Failure Analysis

GPT-4.1 (a cost-optimized model) was tested running the full New Project
wizard. The results illustrate exactly what goes wrong with Tier 3 models.

### What Was Asked

"Read WIZARD-START.md and walk through the New Project flow for an
ai-standard-evaluator project."

### What Should Have Happened

The wizard's 10 phases produce a complete agent project with:
- `project.yaml` tracking all decisions
- Agent code using the chosen framework (Google ADK) with proper imports
- 16-type PII detection with regex patterns
- 13-pattern prompt injection defense
- System prompt scoring ≥7.0/10 across 10 dimensions
- Devil's Advocate + Expert Panel reviews
- 5 documentation files
- CSV test harness + security tests
- Deployment artifacts (Dockerfile, K8s manifest, CI/CD pipeline)

### What Actually Happened (Score: 2/10)

| Issue | Expected | Actual |
|-------|----------|--------|
| **Agent code** | Real ADK agent with `root_agent` | 35-line `main.py` with `print()` statements |
| **Project tracking** | `project.yaml` with all decisions | No `project.yaml` created |
| **PII detection** | 16 regex patterns | 2 substring matches (`"SSN"`, `"credit card"`) |
| **Prompt injection** | 13+ defense patterns | 3 hardcoded strings |
| **System prompt** | ≥7.0/10 quality score | 1.9/10 (11 lines, no structure) |
| **Documentation** | 5 files (README, Architecture, Compliance, API, Testing) | 1 file (thin `docs.md`) |
| **Tests** | pytest suite + CSV harness + security tests | 2 files with `assert True` |
| **Deployment** | Dockerfile + K8s + CI/CD | None generated |
| **Enterprise features** | BigQuery export, cost tracking, alerting, health checks | In-memory Python lists |
| **Files created** | 25+ files | 18 files (all stubs) |

### Root Cause

GPT-4.1 read the WIZARD-START.md phase overview table and treated it
as the complete instructions. It never opened a single step file. All
output was improvised from the 10-line phase descriptions — producing
code that looked structurally plausible but contained zero actual
implementation.

### Lesson

> **The phase overview table is a TABLE OF CONTENTS, not the instructions.**
> Any model that treats it as "the plan" will produce garbage output.
> The actual instructions are in the 34 step files — each containing
> hundreds of lines of structured guidance, templates, and quality gates.

---

## Recommendations for Users

### Before Starting the Wizard

1. **Check your model** — Use a Tier 1 or Tier 2 model. If you're unsure,
   ask the AI "What model are you?" before starting.

2. **Test file reading** — Before starting the wizard, ask:
   *"Read the file `.github/skills/aob-wizard/wizard-steps/WIZARD-START.md` and tell me what the
   first heading says."*
   If the model can't read the file, the wizard won't work.

3. **Use VS Code or Cursor** — These editors support file-reading tools
   that the wizard depends on. Plain chat interfaces (web ChatGPT,
   API playground) won't work without file access.

### During the Wizard

4. **If the model seems to be improvising**, say:
   *"Stop. Read the step file `.github/skills/aob-wizard/wizard-steps/{current-step}.md` and
   follow its MANDATORY EXECUTION RULES."*

5. **If output looks thin or generic**, say:
   *"That doesn't match the step file's instructions. Re-read
   `.github/skills/aob-wizard/wizard-steps/{current-step}.md` and follow every section."*

### If Using a Tier 3 Model

6. **Don't use the full wizard** — Instead, use Surgical Mode to access
   individual capabilities (reviews, scans, pattern exploration).
   Surgical operations are simpler and don't require multi-file
   instruction following.

7. **Consider upgrading** — Most editors let you switch models.
   In VS Code Copilot, click the model selector. In Cursor, go to
   Settings → Models. The wizard experience with a Tier 1 model
   is dramatically better.

---

## Technical Details: Why Weak Models Fail

### The Improvisation Trap

WIZARD-START.md contains a phase overview table with 10 rows — one per
phase. Each row has a 5–10 word description like "Choose LLM, tools,
enterprise features." A strong model treats this as a navigation aid and
reads the actual step files. A weak model treats it as the complete
instruction set and wings it.

### The Context Window Problem

The full wizard is ~15,500 lines across 34 files (~77–92K tokens).
No model loads all of this at once — they load step files on demand.
But this requires the model to:

1. Recognize "Load file X" as an action to perform (not just text to read)
2. Actually open the file using its tool-use capabilities
3. Follow the loaded file's instructions instead of its own improvisation

Models without strong tool-use capabilities fail at step 1. Models with
weak instruction following fail at step 3.

### The Enforcement Gap

Each step file contains MANDATORY EXECUTION RULES at the top — but
these only work if the model reads the file. It's a bootstrapping
problem: the rules that enforce correct behavior are inside the files
that the model needs to be told to read.

The `.cursorrules` and `.github/copilot-instructions.md` files address
this by injecting baseline instructions before the conversation starts.
But models that don't support system-level injection (or that deprioritize
it) miss this safety net entirely.

---

## Version History

| Date | Change |
|------|--------|
| 2026-03-10 | Initial version — created after GPT-4.1 failure analysis |
