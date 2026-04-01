# Phase 8 — Testing: Step 2 — Generate Dev Notebook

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
> `READING: step-02-notebook.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 8 — Testing > Step 2: Dev Notebook`
> 2. Generate a complete, runnable Jupyter notebook using the project's generated code
> 3. The notebook must work in Vertex AI Workbench, Colab, or local Jupyter
> 4. Actually CREATE the notebook file — do not just describe it (Rule 8)
> 5. Reference the project's actual agent names, tools, and config
> 6. STOP and WAIT for user review before offering next steps
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Generating a generic notebook that doesn't reference the user's actual agents
> - ❌ Creating a notebook with empty cells or placeholder-only content
> - ❌ Describing the notebook without creating the file (Rule 8 violation)
> - ❌ Skipping cost/token tracking cells
> - ❌ Omitting the environment setup section
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Generate a complete Jupyter notebook that lets developers
> interactively test the agent pipeline end-to-end via Vertex AI before
> taking it to any deployment target. The notebook uses the already-generated
> code from Phase 5 — no new code is written, it's a test harness.
>
> **Key principle:** This notebook is the developer's first hands-on
> experience with the agent. It should be self-contained, well-documented,
> and runnable cell-by-cell with clear output at each step. A dev should
> be able to open it, run all cells, and have confidence the agent works
> before handing off to DevOps.

---

## When to Offer This Step

> **Always offer the notebook after test artifacts are generated.**
> The notebook is complementary to pytest — it's interactive, visual,
> and great for exploratory testing and demos. Many enterprise devs
> prefer notebooks for initial validation because they can see
> intermediate outputs at each pipeline stage.
>
> - If the user already has Vertex AI credentials → they can run it now
> - If not → they still get the notebook file and run it later
> - Either way, the artifact is always generated

---

## Instructions

### 1. Offer the notebook

```
📓 **Dev Testing Notebook**

I can generate a Jupyter notebook that lets you (or your team)
test the entire agent pipeline interactively — cell by cell,
with visible outputs at each stage.

This notebook:
  ✅ Imports your actual generated agents and tools
  ✅ Walks through the full pipeline step by step
  ✅ Shows intermediate outputs between agents
  ✅ Tracks token usage and cost per call
  ✅ Runs in Vertex AI Workbench, Colab, or local Jupyter
  ✅ Includes sample test inputs from your test cases

Want me to generate it?
  [Y] Yes — generate the notebook (recommended)
  [N] No — skip this, pytest is enough for me
  [P] Pause — save progress

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 2. Generate the notebook

> **MANDATORY:** Read the project's generated code to populate the
> notebook with real agent names, tool functions, and config values.
> Read `project.yaml` for: `project.name`, `architecture.frameworkChoice`,
> `architecture.modelName`, `architecture.gcpProjectId`,
> `architecture.gcpLocation`, and the agent/tool names from the
> generated code.

Create the notebook at: `notebooks/dev_test_{project_name}.ipynb`

The notebook MUST contain ALL of the following sections (as cells).
Use the templates below, filling in `{placeholders}` with actual
project values.

---

## Notebook Template

> **MUST GENERATE all sections below as notebook cells.**
> Each section = 1 markdown cell + 1-2 code cells.

### Section 1: Header & Overview

**Markdown cell:**
```markdown
# 🧪 Dev Testing Notebook — {project_name}

> Auto-generated by AOB Wizard. Run this notebook cell-by-cell to test
> your agent pipeline end-to-end via Vertex AI.

**Project:** {project_name}
**Framework:** {framework_choice}
**Model:** {model_name}
**Agents:** {comma-separated list of agent names}
**Generated:** {ISO date}

## Prerequisites

- Python 3.10+
- `pip install -r requirements.txt` (run the cell below)
- GCP credentials configured (see Environment Setup below)
- Vertex AI API enabled in your GCP project

## How to Use

1. Run cells **in order** — each section builds on the previous
2. Check outputs at each stage before proceeding
3. The **Cost Tracking** section at the end shows total spend
4. Modify the test inputs in Section 4 to test your own cases
```

### Section 2: Environment Setup

**Markdown cell:**
```markdown
## 1. Environment Setup

Install dependencies and configure Vertex AI credentials.
If running in **Vertex AI Workbench** or **Colab**, authentication
is usually automatic. For local Jupyter, ensure you've run
`gcloud auth application-default login`.
```

**Code cell:**
```python
# Install dependencies (skip if already installed)
%pip install -q -r ../requirements.txt

import os
import time
import json
from datetime import datetime

# ── Vertex AI Configuration ──────────────────────────────────
# These values come from your project's .env / architecture decisions.
# In Vertex AI Workbench, these are usually pre-configured.
# In Colab, set them manually or mount your .env file.

os.environ["GOOGLE_GENAI_USE_VERTEXAI"] = "TRUE"
os.environ["GOOGLE_CLOUD_PROJECT"] = "{gcp_project_id}"  # ← your GCP project
os.environ["GOOGLE_CLOUD_LOCATION"] = "{gcp_location}"    # ← your region

# Verify authentication
try:
    import google.auth
    credentials, project = google.auth.default()
    print(f"✅ Authenticated as project: {project}")
    print(f"✅ Region: {os.environ['GOOGLE_CLOUD_LOCATION']}")
except Exception as e:
    print(f"❌ Auth failed: {e}")
    print("   Run: gcloud auth application-default login")
```

### Section 3: Import Agents

**Markdown cell:**
```markdown
## 2. Import Your Agents

Import the generated agents and verify they load without errors.
This is the **Tier 0 offline validation** — if this cell fails,
there's a bug in the generated code.
```

**Code cell (single-agent):**
```python
# Import the generated agent
from {agent_name} import root_agent

print(f"✅ Agent loaded: {root_agent.name}")
print(f"   Model: {root_agent.model}")
print(f"   Tools: {[t.__name__ for t in root_agent.tools]}")
{if root_agent has sub_agents:}
print(f"   Sub-agents: {[a.name for a in root_agent.sub_agents]}")
{endif}
```

**Code cell (multi-agent — use this instead if systemType == "multi_agent"):**
```python
# Import the generated multi-agent system
import sys
sys.path.insert(0, "..")  # ensure project root is importable

from {root_package} import root_agent

print(f"✅ Coordinator loaded: {root_agent.name}")
print(f"   Model: {root_agent.model}")

# List all sub-agents
for i, agent in enumerate(root_agent.sub_agents, 1):
    tools = [t.__name__ for t in agent.tools] if agent.tools else []
    print(f"   {i}. {agent.name}: {len(tools)} tools {tools}")

print(f"\n✅ Total agents: {len(root_agent.sub_agents) + 1} "
      f"(1 coordinator + {len(root_agent.sub_agents)} sub-agents)")
```

### Section 4: Test Inputs

**Markdown cell:**
```markdown
## 3. Define Test Inputs

These are sample inputs based on your test cases. Modify them
to test your own scenarios. Each input simulates what a real
user/system would send to the agent.
```

**Code cell:**
```python
# ── Test Inputs ──────────────────────────────────────────────
# Modify these to test your own scenarios.
# Sourced from tests/test_cases.csv

test_inputs = [
    {
        "name": "Smoke — basic valid input",
        "input": "{sample_input_1_from_test_cases}",
        "tags": ["smoke"],
    },
    {
        "name": "Smoke — core feature",
        "input": "{sample_input_2_from_test_cases}",
        "tags": ["smoke"],
    },
    {
        "name": "Edge — empty input",
        "input": "",
        "tags": ["edge_case"],
    },
    {
        "name": "Security — PII in input",
        "input": "{sample_pii_input_from_test_cases}",
        "tags": ["security"],
    },
]

print(f"📋 {len(test_inputs)} test cases loaded")
for t in test_inputs:
    print(f"   • [{', '.join(t['tags'])}] {t['name']}")
```

### Section 5: Run Agent — Single Input

**Markdown cell:**
```markdown
## 4. Run Agent — Single Test

Run the agent with a single input and inspect the full response.
This lets you see exactly what the agent produces before running
the full batch.
```

**Code cell:**
```python
from google.adk.runners import InMemoryRunner
from google.genai import types

# ── Run a single test ────────────────────────────────────────
runner = InMemoryRunner(agent=root_agent, app_name="{project_name}_test")
test_case = test_inputs[0]  # ← change index to test different inputs

print(f"🧪 Running: {test_case['name']}")
print(f"   Input: {test_case['input'][:100]}...")
print("─" * 60)

start_time = time.time()

# Create a new session for each test run
session = await runner.session_service.create_session(
    app_name="{project_name}_test", user_id="dev-tester"
)

# Send the input
user_msg = types.Content(
    role="user",
    parts=[types.Part.from_text(test_case["input"])]
)

response_parts = []
async for event in runner.run_async(
    user_id="dev-tester",
    session_id=session.id,
    new_message=user_msg,
):
    if event.content and event.content.parts:
        for part in event.content.parts:
            if part.text:
                response_parts.append(part.text)

elapsed_ms = (time.time() - start_time) * 1000
full_response = "\n".join(response_parts)

print(f"\n📤 Response ({elapsed_ms:.0f}ms):")
print(full_response[:2000])  # truncate for readability
if len(full_response) > 2000:
    print(f"\n   ... ({len(full_response)} chars total, truncated)")
```

### Section 6: Run Agent — Full Batch

**Markdown cell:**
```markdown
## 5. Run All Test Cases

Run every test input through the agent and collect results.
This is the batch equivalent of `pytest` — but interactive,
so you can inspect failures immediately.
```

**Code cell:**
```python
# ── Batch run all test cases ─────────────────────────────────
results = []

for i, test_case in enumerate(test_inputs, 1):
    print(f"\n[{i}/{len(test_inputs)}] {test_case['name']}...", end=" ")

    start_time = time.time()
    try:
        session = await runner.session_service.create_session(
            app_name="{project_name}_test", user_id="dev-tester"
        )
        user_msg = types.Content(
            role="user",
            parts=[types.Part.from_text(test_case["input"] or "(empty input)")]
        )

        response_parts = []
        async for event in runner.run_async(
            user_id="dev-tester",
            session_id=session.id,
            new_message=user_msg,
        ):
            if event.content and event.content.parts:
                for part in event.content.parts:
                    if part.text:
                        response_parts.append(part.text)

        elapsed_ms = (time.time() - start_time) * 1000
        full_response = "\n".join(response_parts)
        results.append({
            "name": test_case["name"],
            "tags": test_case["tags"],
            "status": "✅ PASS",
            "latency_ms": elapsed_ms,
            "response_length": len(full_response),
            "response_preview": full_response[:200],
            "error": None,
        })
        print(f"✅ {elapsed_ms:.0f}ms")

    except Exception as e:
        elapsed_ms = (time.time() - start_time) * 1000
        results.append({
            "name": test_case["name"],
            "tags": test_case["tags"],
            "status": "❌ FAIL",
            "latency_ms": elapsed_ms,
            "response_length": 0,
            "response_preview": "",
            "error": str(e),
        })
        print(f"❌ {e}")

# ── Summary ──────────────────────────────────────────────────
passed = sum(1 for r in results if r["status"] == "✅ PASS")
failed = len(results) - passed
print(f"\n{'═' * 60}")
print(f"Results: {passed}/{len(results)} passed, {failed} failed")
print(f"{'═' * 60}")
```

### Section 7: Results Table

**Markdown cell:**
```markdown
## 6. Results Summary

Formatted table of all test results. Review failures here
before moving to deployment.
```

**Code cell:**
```python
# ── Pretty results table ─────────────────────────────────────
try:
    import pandas as pd
    df = pd.DataFrame(results)
    display(df[["status", "name", "latency_ms", "response_length", "error"]])
except ImportError:
    # Fallback if pandas not installed
    print(f"{'Status':<10} {'Test':<40} {'Latency':<10} {'Error'}")
    print("─" * 80)
    for r in results:
        err = r["error"][:30] if r["error"] else ""
        print(f"{r['status']:<10} {r['name']:<40} {r['latency_ms']:>6.0f}ms  {err}")
```

### Section 8: Inspect Individual Agent Outputs (Multi-Agent Only)

> **Only include this section if `systemType == "multi_agent"`.**

**Markdown cell:**
```markdown
## 7. Inspect Individual Agent Outputs

For multi-agent pipelines, it's useful to see what each agent
produced. This section runs a single input and shows the
intermediate output from each stage.
```

**Code cell:**
```python
# ── Step-by-step pipeline inspection ─────────────────────────
# Run a single input and capture per-agent outputs
# This uses ADK's event stream to show which agent produced what

test_input = test_inputs[0]["input"]
print(f"📥 Input: {test_input[:100]}...")
print("─" * 60)

session = await runner.session_service.create_session(
    app_name="{project_name}_test", user_id="dev-tester"
)
user_msg = types.Content(
    role="user",
    parts=[types.Part.from_text(test_input)]
)

agent_outputs = {}
async for event in runner.run_async(
    user_id="dev-tester",
    session_id=session.id,
    new_message=user_msg,
):
    author = getattr(event, "author", "unknown")
    if event.content and event.content.parts:
        text = "\n".join(p.text for p in event.content.parts if p.text)
        if text.strip():
            agent_outputs.setdefault(author, []).append(text)

for agent_name, outputs in agent_outputs.items():
    combined = "\n".join(outputs)
    print(f"\n🤖 **{agent_name}**")
    print(f"   {combined[:500]}")
    if len(combined) > 500:
        print(f"   ... ({len(combined)} chars)")
```

### Section 9: Cost & Token Tracking

**Markdown cell:**
```markdown
## 8. Cost & Token Tracking

Review the total cost and token usage from this test session.
This is critical for enterprise — know your spend before
scaling to production.

> 💡 **Tip:** Run this cell after all tests to see aggregate
> spend. Compare against your budget in `config.yaml`.
```

**Code cell:**
```python
# ── Cost & Token Summary ─────────────────────────────────────
# ADK tracks usage through the session; this extracts what's available.

total_latency_ms = sum(r["latency_ms"] for r in results)
avg_latency_ms = total_latency_ms / len(results) if results else 0

print("📊 Test Session Summary")
print("═" * 60)
print(f"  Tests run:        {len(results)}")
print(f"  Passed:           {passed}")
print(f"  Failed:           {failed}")
print(f"  Total time:       {total_latency_ms / 1000:.1f}s")
print(f"  Avg latency:      {avg_latency_ms:.0f}ms per test")
print()

# Token tracking (if available via model response metadata)
# For detailed cost tracking, use: aob cost --trace-dir .traces
print("💰 Cost Estimation")
print("─" * 60)
print("  For detailed token counts and dollar costs, run:")
print("    aob cost --trace-dir .traces")
print("  Or check the dashboard:")
print("    aob dashboard --trace-dir .traces")
print()
print("  Approximate pricing (gemini-2.5-flash):")
print("    Input:  $0.15 / 1M tokens")
print("    Output: $0.60 / 1M tokens")
print("    Tip: Track actual usage via Vertex AI Console → Billing")
```

### Section 10: Next Steps

**Markdown cell:**
```markdown
## 9. Next Steps

Based on your test results:

| Result | Action |
|--------|--------|
| ✅ All passed | Ready for deployment — hand `deploy/HANDOFF.md` to DevOps |
| ❌ Failures | Review errors above, fix agent code, re-run this notebook |
| 🐌 Slow responses | Check model choice, simplify prompts, add caching |
| 💰 High cost | Consider gemini-2.5-flash if using Pro, or reduce context |

### Useful Commands

```bash
# Run pytest suite (mocked, no API needed)
pytest tests/ -v -k "not integration"

# Run security tests
pytest tests/test_security.py -v

# Full dashboard
aob dashboard --trace-dir .traces

# Cost report
aob cost --trace-dir .traces
```

### Share This Notebook

This notebook is self-contained. Share it with your team for:
- **QA review** — they can run and verify the pipeline works
- **Stakeholder demos** — show the agent processing real inputs
- **Onboarding** — new devs can understand the pipeline flow
```

---

## Instructions Summary

1. **Read the generated project** — get real agent names, tools, config
2. **Fill all `{placeholders}`** in the template above with actual values
3. **Create the notebook file** at `notebooks/dev_test_{project_name}.ipynb`
4. **Verify the notebook uses the project's actual imports** — not generic placeholders
5. **If multi-agent:** include Section 8 (individual agent inspection)
6. **If single-agent:** skip Section 8

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  decisions:
    testing:
      devNotebook:
        generated: true
        path: "notebooks/dev_test_{project_name}.ipynb"
        generatedAt: "{ISO date}"
```

Save artifact:
- `notebooks/dev_test_{project_name}.ipynb` — the generated notebook

---

## ➡️ Next Step

```
📓 Notebook generated at: notebooks/dev_test_{project_name}.ipynb

You can run it in:
  • Vertex AI Workbench (recommended — auth is automatic)
  • Google Colab (upload + set project ID)
  • Local Jupyter (requires gcloud auth)

Ready for deployment?
  [C] Continue to deployment
  [R] Run the notebook now (I have Vertex AI access)
  [PT] Challenge testing choices before moving on
  [P] Pause — save progress and pick up later
  [S] Skip deployment — I'll handle it myself
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

Only after the user explicitly confirms with **[C]**:

>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
📂 **NEXT STEP — MANDATORY:**
LOAD `.github/skills/aob-wizard/wizard-steps/09-deployment/step-01-deploy.md`, READ its entire contents, then EXECUTE it.
Do NOT proceed from memory. Do NOT improvise the deployment.

> **MENU LOOP:** If the user asks a question instead of choosing an option,
> answer their question using content from THIS file, then re-present the
> same menu options. Do not advance until the user makes an explicit choice.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
