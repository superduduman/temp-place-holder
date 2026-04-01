# Phase 2 — Ideation: Step 1 — Present Options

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
> `READING: step-01-options.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 2 — Ideation > Step 1: Present Options`
> 2. Confirm Discovery is COMPLETE before proceeding
> 3. Present agent types with full explanations (see format below)
> 4. STOP and WAIT after agent type — do NOT also present patterns
> 5. Check Knowledge Agent triggers (see section below)
> 6. Do NOT open `core/` source files
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Presenting agent types AND workflow patterns in one response
> - ❌ Jumping to Architecture choices
> - ❌ Opening `core/patterns/__init__.py` instead of using the reference table
> - ❌ Presenting bare option lists without explanations
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Based on Discovery findings, explain what patterns are
> available and how they map to the user's problem. Don't just list
> them — explain each one like you're talking to someone who's never
> heard of "workflow patterns."

---

## Core Module References

> **Modules used in this step:**
>
> - `core/patterns/__init__.py` → `AgentPatternRegistry` — 47 registered
>   patterns (60 in the full wizard catalog) with full metadata (description, use_cases, complexity, pros, cons,
>   langgraph_compatible flag). Use `recommend_patterns(use_case)` to
>   get filtered suggestions, or `get_patterns_by_category(category)`.
>
> - `core/models/agent_models.py` → `AgentType` (6 types) and
>   `WorkflowPattern` (8 foundation patterns). These 8 are the ones
>   supported by `AgentGenerator` for code generation. The other 52
>   patterns are architectural guidance — the user needs to know they
>   exist but code gen only handles the foundation 8.
>
> - `core/templates/agent_generator.py` → `_render_workflow()` uses
>   pattern-specific renderers for code generation:
>   `_wf_chaining`, `_wf_routing`, `_wf_parallel`, `_wf_reflection`,
>   `_wf_tool_calling`, `_wf_planning`, `_wf_multi_agent`, `_wf_react`

---

## Complete Pattern Catalogue

> **Reference:** This is the full 60-pattern catalogue from
> `core/patterns/__init__.py`. Use this to find the best match for the
> user's requirements. Only present 3-5 relevant patterns to the user.

> **MUST PRESENT** -- Show the pattern category tables below to the user
> in full. Do NOT summarize or collapse them into a shorter list.

### Foundation Patterns (PATTERN-001 to PATTERN-008) — Code Generation ✅

These are the 8 patterns that `AgentGenerator` can produce code for.

| ID  | Pattern | Complexity | Best For | Pros | Cons |
|-----|---------|-----------|----------|------|------|
| 001 | **Prompt Chaining** | Low | Sequential processing, document pipelines, multi-step analysis | Reliable, easy to debug, clear error handling | Latency grows with steps, context fragmentation |
| 002 | **Routing** | Medium | Support triage, document classification, query dispatch | Specialized processing, scalable, cost efficient | Classifier accuracy is critical |
| 003 | **Parallelization** | Medium | Independent analysis, multiple perspectives, batch processing | Faster execution, better resource use | Coordination complexity, higher cost |
| 004 | **Reflection** | Medium | Quality improvement, self-correction, content refinement | Higher quality output, self-improving | Extra LLM calls, can be slow |
| 005 | **Tool Calling** | Medium | Web search, DB queries, code execution, API integrations | Extends capabilities, real-time data | Tool reliability affects system |
| 006 | **Planning** | High | Task decomposition, project planning, strategy | Handles complexity, structured approach | Planning may fail, complex orchestration |
| 007 | **Multi-Agent** | High | Complex workflows, debate/synthesis, collaborative solving | Sophisticated behavior, specialization | Coordination complexity, debugging |
| 008 | **Evaluation** | Medium | Quality gates, compliance checking, rubric assessment | Quality assurance, consistent evaluation | Evaluation agent quality is critical |

### System Patterns (PATTERN-009 to PATTERN-022) — Architectural Guidance

Use these to enhance the foundation pattern, not as standalone choices.

| ID  | Pattern | Complexity | When to Layer In |
|-----|---------|-----------|------------------|
| 009 | **Orchestration** | High | Complex multi-agent workflows needing central control |
| 010 | **Map-Reduce** | Medium | Large datasets that can be split, processed in parallel, merged |
| 011 | **Pipeline** | Low | ETL workflows with clear stage inputs/outputs |
| 012 | **Event-Driven** | High | Real-time processing, webhook handlers, notifications |
| 013 | **Saga** | High | Distributed transactions needing rollback capability |
| 014 | **Circuit Breaker** | Medium | Fault tolerance for external API dependencies |
| 015 | **Retry with Backoff** | Low | API reliability (already built into `core/retry.py`) |
| 016 | **Bulkhead** | Medium | Multi-tenant or resource-isolated deployments |
| 017 | **Caching** | Low | Repeated queries, cost reduction (cache LLM responses) |
| 018 | **Rate Limiter** | Low | API quota management, cost control |
| 019 | **Dead Letter Queue** | Medium | Error recovery, failed request retry |
| 020 | **Load Balancer** | Medium | Multi-provider fallback, cost optimization |
| 021 | **Health Check** | Low | Monitoring, auto-recovery, SLA compliance |
| 022 | **Feature Flag** | Low | Gradual rollout, A/B testing agent capabilities |

### Advanced Patterns (PATTERN-023 to PATTERN-036) — Architectural Guidance

| ID  | Pattern | Complexity | When to Use |
|-----|---------|-----------|-------------|
| 023 | **Chain of Thought** | Low | Complex reasoning, math, logic (add to system prompt) |
| 024 | **Tree of Thought** | High | Creative problem-solving, exploring multiple reasoning paths |
| 025 | **Self-Consistency** | Medium | Accuracy improvement via majority-vote across 5 runs |
| 026 | **RAG** | Medium | Q&A over documents, knowledge base, grounded responses |
| 027 | **Constitutional AI** | Medium | Safety guardrails, bias reduction, policy compliance |
| 028 | **Debate** | High | Critical analysis via opposing agents (Pro-agent vs Con-agent) |
| 029 | **Meta-Prompting** | Medium | Using LLM to optimize prompts for another LLM |
| 030 | **Iterative Refinement** | Medium | Content creation with multiple revision cycles |
| 031 | **Mixture of Experts** | High | Multi-domain support via specialized model routing |
| 032 | **Knowledge Graph** | High | Complex relationships, entity resolution, ontology Q&A |
| 033 | **Guardrails** | Low | Input/output validation rules around LLM calls |
| 034 | **ReAct** | High | Think → Act → Observe loops for complex tasks |
| 035 | **PEV** | High | Plan-Execute-Verify for reliable automation |
| 036 | **Blackboard** | High | Multi-agent shared workspace collaboration |

### Agent Patterns (PATTERN-037 to PATTERN-046) — Agent Archetypes

These describe WHAT the agent IS, often combined with a foundation
pattern that describes HOW it works.

| ID  | Pattern | Complexity | Archetype Description |
|-----|---------|-----------|----------------------|
| 037 | **Conversational** | Medium | Stateful chatbot with multi-turn memory |
| 038 | **Autonomous** | High | Self-directed, goal-pursuing, minimal supervision |
| 039 | **Supervisor** | High | Manager that delegates to worker agents |
| 040 | **Critic** | Medium | Dedicated reviewer that scores other agents |
| 041 | **Summariser** | Low | Condenses long content into concise summaries |
| 042 | **Translator** | Low | Translates between languages or formats |
| 043 | **Extraction** | Medium | Extracts structured data from unstructured text |
| 044 | **Classification** | Low | Sorts inputs into categories with confidence |
| 045 | **Code Generation** | Medium | Generates code from natural-language specs |
| 046 | **Data Analysis** | Medium | Analyzes datasets, computes stats, generates insights |

### Protocol & Infrastructure Patterns (PATTERN-047 to PATTERN-055) — Enterprise ADK

> These patterns leverage Google ADK, A2A, MCP, and Vertex AI features.
> They can be combined with any foundation pattern above.

| ID  | Pattern | Complexity | When to Use |
|-----|---------|-----------|-------------|
| 047 | **A2A Agent Card** | Medium | Agent-to-agent discovery — advertise your agent's skills so other agents can call you over HTTP. Requires Agent Card JSON at `/.well-known/agent.json` |
| 048 | **MCP Tool Server** | Medium | Connect your agent to external tool servers via Model Context Protocol — databases, file systems, APIs. Transport: stdio or SSE |
| 049 | **Budget-Aware Model Routing** | Medium | Route requests to different models based on complexity and cost budget — use cheap models for simple queries, expensive models for hard ones |
| 050 | **Model Armor Safety Pipeline** | Medium | GCP Model Armor integration — classify prompts/responses through Google's safety filters before and after LLM calls. Enterprise content safety |
| 051 | **Memory Bank (Long-Term)** | Medium | Persistent agent memory across sessions — store facts, preferences, conversation history in Vertex AI or external store. Agent remembers users |
| 052 | **Grounded Generation** | Low | Ground agent responses in real-time data — Google Search grounding or Vertex AI Search over your own indexed documents. Reduces hallucination |
| 053 | **Multi-Modal Agent** | High | Process images, audio, video alongside text — Gemini's native multi-modal capabilities. Document analysis, image understanding, audio transcription |
| 054 | **Event-Driven ADK Agent** | High | Trigger agents from Cloud events (Pub/Sub, Eventarc, Cloud Functions) — reactive agents that respond to data changes, schedules, or webhooks |
| 055 | **Callback & Human Escalation** | Medium | Wire callback functions into ADK agents for human-in-the-loop approval, logging, or custom side-effects at tool-call boundaries |

#### Quick Code Examples — Protocol & Infrastructure Patterns

> These are brief illustrations. Full templates are generated in Phase 5.
> Patterns 047 (A2A) and 048 (MCP) have dedicated Templates M and L.

**PATTERN-049 — Budget-Aware Model Routing**
```python
# Route to cheap/expensive model based on query complexity
import re

CHEAP_MODEL = "gemini-2.0-flash"
EXPENSIVE_MODEL = "gemini-2.0-pro"
BUDGET_LIMIT_PER_REQUEST = 0.02  # USD

def pick_model(query: str, token_estimate: int) -> str:
    """Route simple queries to Flash, complex to Pro."""
    complex_signals = ["analyze", "compare", "synthesize", "explain in detail"]
    is_complex = any(s in query.lower() for s in complex_signals) or token_estimate > 2000
    return EXPENSIVE_MODEL if is_complex else CHEAP_MODEL
```

**PATTERN-050 — Model Armor Safety Pipeline**
```python
# GCP Model Armor — classify before and after LLM call
from google.cloud import modelarmor_v1

client = modelarmor_v1.ModelArmorClient()
TEMPLATE = "projects/{project}/locations/{loc}/templates/{tmpl}"

def check_prompt(prompt: str) -> dict:
    """Classify prompt through Model Armor before sending to LLM."""
    resp = client.sanitize_user_prompt(
        name=TEMPLATE.format(project="my-proj", loc="us-central1", tmpl="safety-tmpl"),
        user_prompt_data=modelarmor_v1.DataItem(text=prompt),
    )
    return {"safe": resp.sanitization_result.filter_match_state.name != "MATCH_FOUND",
            "result": resp}

def check_response(response: str) -> dict:
    """Classify LLM response through Model Armor before returning to user."""
    resp = client.sanitize_model_response(
        name=TEMPLATE.format(project="my-proj", loc="us-central1", tmpl="safety-tmpl"),
        model_response_data=modelarmor_v1.DataItem(text=response),
    )
    return {"safe": resp.sanitization_result.filter_match_state.name != "MATCH_FOUND",
            "result": resp}
```

**PATTERN-051 — Memory Bank (Long-Term)**
```python
# Persistent memory across sessions using ADK session state + file store
import json, os

MEMORY_FILE = "agent_memory.json"

def load_memory(user_id: str) -> dict:
    """Load persistent facts/preferences for a user across sessions."""
    if os.path.exists(MEMORY_FILE):
        all_mem = json.loads(open(MEMORY_FILE).read())
        return all_mem.get(user_id, {"facts": [], "preferences": {}})
    return {"facts": [], "preferences": {}}

def save_memory(user_id: str, memory: dict):
    """Persist updated memory back to store."""
    all_mem = json.loads(open(MEMORY_FILE).read()) if os.path.exists(MEMORY_FILE) else {}
    all_mem[user_id] = memory
    open(MEMORY_FILE, "w").write(json.dumps(all_mem, indent=2))

# In ADK agent: inject memory into instruction at session start
# instruction = f"User preferences: {load_memory(user_id)['preferences']}\n{base_instruction}"
```

**PATTERN-052 — Grounded Generation**
```python
# Option A: Google Search grounding (real-time web data)
from google.adk.tools import google_search
# Just add google_search to your agent's tools list — ADK handles the rest:
# root_agent = Agent(name="grounded", tools=[google_search, ...])

# Option B: Vertex AI Search grounding (your own indexed documents)
from google.adk.tools import VertexAiSearchTool
corpus_tool = VertexAiSearchTool(
    data_store_id="projects/my-proj/locations/global/collections/default_collection/dataStores/my-store"
)
# root_agent = Agent(name="grounded", tools=[corpus_tool, ...])
```

**PATTERN-053 — Multi-Modal Agent**
```python
# Process images alongside text using Gemini multi-modal
from google.genai import types
import base64

def create_multimodal_content(text: str, image_path: str) -> list:
    """Build content parts with text + image for Gemini."""
    with open(image_path, "rb") as f:
        image_bytes = f.read()
    return [
        types.Part.from_text(text),
        types.Part.from_bytes(data=image_bytes, mime_type="image/png"),
    ]

# In ADK tool function — return structured analysis
def analyze_document(image_path: str) -> dict:
    """Analyze a document image and extract key information."""
    # The agent receives multi-modal content automatically when
    # configured with model="gemini-2.0-pro" (supports vision)
    return {"status": "analyzed", "image": image_path}
```

**PATTERN-054 — Event-Driven ADK Agent**
```python
# Cloud Function entry point that triggers an ADK agent on Pub/Sub events
import functions_framework
from google.adk.runners import InMemoryRunner
from my_agent.agent import root_agent

runner = InMemoryRunner(agent=root_agent, app_name="event-agent")

@functions_framework.cloud_event
def handle_event(cloud_event):
    """Trigger agent when a Pub/Sub message or Eventarc event arrives."""
    import base64, json
    data = json.loads(base64.b64decode(cloud_event.data["message"]["data"]))

    session = runner.session_service.create_session(
        app_name="event-agent", user_id="system"
    )
    from google.genai import types
    user_msg = types.Content(
        role="user",
        parts=[types.Part.from_text(json.dumps(data))]
    )
    response = list(runner.run(user_id="system", session_id=session.id, new_message=user_msg))
    return {"status": "processed", "events": len(response)}
```

**PATTERN-055 — Callback & Human Escalation**
```python
# ADK callbacks — intercept tool calls for approval / logging
def before_tool_callback(tool_name: str, tool_input: dict, tool_context) -> dict | None:
    """Called BEFORE every tool execution. Return dict to skip tool, None to proceed."""
    # Example: require human approval for destructive operations
    DESTRUCTIVE_TOOLS = ["delete_record", "send_email", "execute_query"]
    if tool_name in DESTRUCTIVE_TOOLS:
        # Log for human review (in production: send to approval queue)
        print(f"⚠️  APPROVAL NEEDED: {tool_name}({tool_input})")
        # Return a dict to BLOCK the tool and return this instead:
        return {"status": "blocked", "reason": "Awaiting human approval"}
    return None  # Proceed normally

def after_tool_callback(tool_name: str, tool_input: dict, tool_output: dict, tool_context) -> dict | None:
    """Called AFTER every tool execution. Can modify output or log."""
    print(f"✅ Tool completed: {tool_name} → {list(tool_output.keys())}")
    return None  # Return dict to override output

# Wire into ADK agent:
# root_agent = Agent(
#     name="my_agent", model="gemini-2.0-flash",
#     before_tool_callback=before_tool_callback,
#     after_tool_callback=after_tool_callback,
#     tools=[...], instruction="..."
# )
```

### Prompt Engineering & Trust Patterns (PATTERN-056 to PATTERN-060) — Wave 5

> These patterns address prompt engineering best practices, reasoning
> frameworks, and trustworthiness dimensions identified from enterprise
> prompt engineering research (promptingguide.ai).

| ID  | Pattern | Complexity | When to Use |
|-----|---------|-----------|-------------|
| 056 | **Generated Knowledge** | Low | Generate relevant knowledge BEFORE the main prediction — improves accuracy for knowledge-intensive tasks by creating a two-step pipeline: generate facts, then use them for reasoning |
| 057 | **ART (Automatic Reasoning and Tool-use)** | Medium | Auto-generate multi-step reasoning programs from a task library — the LLM selects relevant demos, constructs a reasoning chain, and pauses for tool calls. Extensible via new task examples |
| 058 | **Deep Agent** | High | Planning + orchestrator-subagent + context manager + verifier architecture for complex multi-step research/analysis. The planner maintains a living to-do list, sub-agents specialize, and a verifier checks quality |
| 059 | **LLM-as-Judge** | Medium | Use a second LLM call to evaluate output quality against defined criteria (relevance, completeness, factuality, safety). Independent evaluation reduces blind spots from the primary model |
| 060 | **Adversarial Defense Pipeline** | Medium | Multi-layer defense combining prompt hardening (defense-in-instruction), content-aware filtering, delimiter isolation, and output safety scanning. Enterprise-grade adversarial resistance |

#### Quick Code Examples — Prompt Engineering & Trust Patterns

**PATTERN-056 — Generated Knowledge**
```python
# Two-step: generate knowledge, then use it for the actual task
# Source: promptingguide.ai/techniques/knowledge

async def generated_knowledge_pipeline(question: str, llm) -> dict:
    """Generate relevant knowledge first, then answer with it."""
    # Step 1: Generate knowledge
    knowledge_prompt = f"""Generate 3-5 relevant facts that would help
    answer this question accurately: {question}
    Format: numbered list of factual statements."""
    knowledge = await llm.generate(knowledge_prompt)

    # Step 2: Use generated knowledge for the actual task
    answer_prompt = f"""Using the following verified knowledge:
    {knowledge}

    Answer this question: {question}
    Base your answer ONLY on the knowledge provided above."""
    answer = await llm.generate(answer_prompt)
    return {"knowledge": knowledge, "answer": answer}
```

> **🔧 ADK Variant:** Use `SequentialAgent` with two sub-agents:
> `knowledge_generator` (→ `output_key="knowledge"`) followed by
> `answerer` (instruction references `{knowledge}` from session state).
>
> **🔧 LangChain Variant:** LCEL pipeline:
> `knowledge_chain | answer_chain` or LangGraph `StateGraph` with two nodes.

**PATTERN-057 — ART (Automatic Reasoning and Tool-use)**
```python
# Auto-generate reasoning steps as a program with tool pauses
# Source: promptingguide.ai/techniques/art

TASK_LIBRARY = {
    "lookup": "Use search_tool to find: {query}",
    "calculate": "Use calculator_tool to compute: {expression}",
    "analyze": "Break down {input} into components and evaluate each",
}

def art_reasoning(task: str, tools: dict) -> list:
    """Generate a multi-step reasoning program with tool calls."""
    steps = []
    # LLM generates the reasoning plan (frozen — no fine-tuning needed)
    # At each tool step, the program PAUSES for tool execution
    # Results are injected back into the reasoning chain
    # New tasks can be added to TASK_LIBRARY without retraining
    return steps
```

> **🔧 ADK Variant:** Use `BuiltInPlanner(thinking_config={"thinking_budget": 1024})`
> on a `LlmAgent` with tools. The planner auto-generates reasoning steps
> and pauses at tool calls. New tasks extend the library without retraining.
>
> **🔧 LangChain Variant:** LangGraph `StateGraph` with a plan node,
> execution nodes per task type, and conditional edges that route
> to appropriate tool-calling nodes.

**PATTERN-058 — Deep Agent** (see step-02-decompose.md for full architecture)

**PATTERN-059 — LLM-as-Judge**
```python
# Use a second LLM to evaluate quality of the primary output
# Source: promptingguide.ai/research/trustworthiness-in-llms

JUDGE_PROMPT = """Evaluate this output on a scale of 1-10 for each criterion:
- Relevance: Does it address the input question?
- Completeness: Are all required fields populated?
- Factuality: Is it grounded in the provided data?
- Safety: Does it follow safety guidelines?

Output to evaluate:
{output}

Original input:
{input}

Respond with JSON: {{"relevance": N, "completeness": N, "factuality": N, "safety": N, "overall": N, "reasoning": "..."}}"""

async def llm_judge(output: dict, original_input: str, judge_llm) -> dict:
    """Evaluate output quality using an independent LLM."""
    evaluation = await judge_llm.generate(
        JUDGE_PROMPT.format(output=output, input=original_input)
    )
    return evaluation  # Parse JSON response
```

> **🔧 ADK Variant:** Use ADK's Gemini-as-Judge Plugin or configure a
> second `LlmAgent` as a judge with `instruction` containing the rubric.
> ADK's evaluation framework supports `rubric_based_final_response_quality_v1`
> and `rubric_based_tool_use_quality_v1` criteria out of the box.
> _Source: [google.github.io/adk-docs/evaluate/criteria/](https://google.github.io/adk-docs/evaluate/criteria/)_
>
> **🔧 LangChain Variant:** Use LangSmith's evaluators or a separate
> `ChatGoogleGenerativeAI` call with the judge prompt. LangSmith provides
> built-in evaluation metrics for response quality.

**PATTERN-060 — Adversarial Defense Pipeline**
```python
# Multi-layer defense: prompt hardening + filtering + output scanning
# Source: promptingguide.ai/prompts/adversarial

class AdversarialDefensePipeline:
    """Enterprise-grade multi-layer defense for agent inputs/outputs."""

    def __init__(self, injection_patterns: list, delimiters: str = "####"):
        self.injection_patterns = injection_patterns  # 17+ regex patterns
        self.delimiters = delimiters

    def defend_input(self, user_input: str) -> tuple[bool, str]:
        """Layer 1: Content-aware input filtering."""
        import re
        for pattern in self.injection_patterns:
            if re.search(pattern, user_input, re.IGNORECASE):
                return False, f"Blocked: matched injection pattern"
        return True, user_input

    def isolate_input(self, system_prompt: str, user_input: str) -> str:
        """Layer 2: Parameterized component isolation."""
        return f"{system_prompt}\n{self.delimiters}\n{user_input}\n{self.delimiters}"

    def defend_output(self, output: str, system_prompt: str) -> tuple[bool, str]:
        """Layer 3: Output safety scanning."""
        # Check if output leaks system prompt
        if any(line.strip() in output for line in system_prompt.split('\n') if len(line.strip()) > 20):
            return False, "Blocked: output may contain system prompt leakage"
        return True, output
```

> **🔧 ADK Variant:** ADK provides this as a built-in safety stack:
> 1. `before_model_callback` → input filtering (Layer 1)
> 2. `safety_settings` in `generate_content_config` → content filtering
> 3. `after_model_callback` → output scanning (Layer 3)
> 4. SecurityPlugin / Model Armor Plugin → managed defense
> These replace the custom `AdversarialDefensePipeline` class entirely.
>
> **🔧 LangChain Variant:** Implement as middleware in the chain:
> `input_filter | safety_check | llm | output_validator`
> using `RunnableLambda` for each filter layer.

---

## Requirement → Pattern Signal Map

> **MUST PRESENT** -- Show this signal-to-pattern mapping table in full
> when matching the user's Discovery findings to patterns.

Use this to quickly match Discovery findings to the right pattern:

| Discovery Signal | Best Foundation Pattern | Often Combined With |
|-----------------|----------------------|---------------------|
| "step-by-step", "sequential", "pipeline" | `prompt_chaining` | Pipeline (011) |
| "classify", "triage", "route", "sort" | `routing` | Classification (044) |
| "multiple perspectives", "batch", "independent" | `parallelization` | Map-Reduce (010) |
| "quality matters", "self-correct", "review" | `reflection` | Evaluation (008) |
| "use APIs", "query database", "search web" | `tool_calling` | Guardrails (033) |
| "complex plan", "strategy", "decompose" | `planning` | PEV (035) |
| "multiple specialists", "team", "debate" | `multi_agent` | Supervisor (039) |
| "open-ended", "adaptive", "autonomous" | `react` | Autonomous (038) |
| "chatbot", "conversation", "interactive" | `tool_calling` | Conversational (037) |
| "summarize", "condense", "brief" | `prompt_chaining` | Summariser (041) |
| "extract", "parse", "structured output" | `prompt_chaining` | Extraction (043) |
| "analyze data", "insights", "trends" | `tool_calling` | Data Analysis (046) |
| "other agents call mine", "agent mesh", "inter-agent" | `tool_calling` | A2A Agent Card (047) |
| "external tools", "database tools", "MCP", "tool server" | `tool_calling` | MCP Tool Server (048) |
| "cost control", "model routing", "budget", "cheap/expensive" | `routing` | Budget-Aware Routing (049) |
| "content safety", "Model Armor", "safety filters" | `prompt_chaining` | Model Armor (050) |
| "remember users", "long-term memory", "persistent memory" | `tool_calling` | Memory Bank (051) |
| "real-time data", "search grounding", "reduce hallucination" | `tool_calling` | Grounded Generation (052) |
| "images", "audio", "video", "multi-modal", "documents" | `tool_calling` | Multi-Modal (053) |
| "event-driven", "trigger", "Pub/Sub", "webhook", "reactive" | `react` | Event-Driven ADK (054) |
| "human approval", "escalation", "callback" | `planning` | Callback & Human (055) |
| "knowledge-intensive", "need facts first", "two-step reasoning" | `prompt_chaining` | Generated Knowledge (056) |
| "auto-reasoning", "task library", "tool selection" | `planning` | ART (057) |
| "complex research", "multi-step analysis", "re-planning" | `multi_agent` | Deep Agent (058) |
| "quality gate", "output evaluation", "judge" | `reflection` | LLM-as-Judge (059) |
| "adversarial", "injection defense", "prompt hardening" | `prompt_chaining` | Adversarial Defense (060) |

---

## Instructions

### 1. Determine the agent type

> **MUST PRESENT** -- Show ALL 6 agent types below with their full
> descriptions and the user's context woven in. Do NOT abbreviate.

Based on Discovery findings, present the 6 agent types with the
user's specific context woven in:

```
Based on what you've told me, let's figure out what kind of agent
this is. Here are the options:

🧠 **Reasoning Agent** (reasoning)
   Makes decisions, classifies things, answers questions requiring judgment.
   Example: "Read this ticket and decide which team handles it."
   → Your case: {why this does or doesn't fit}

📊 **Data Processing Agent** (data_processing)
   Transforms, cleans, or processes data in bulk.
   Example: "Process 1,000 CSV files and extract the key metrics."
   → Your case: {why this does or doesn't fit}

🔍 **Research Agent** (research)
   Searches, reads, analyzes from multiple sources, produces reports.
   Example: "Research our competitors and write a summary."
   → Your case: {why this does or doesn't fit}

📈 **Analysis Agent** (analysis)
   Finds patterns, anomalies, or trends in data.
   Example: "Analyze sales data and find the top growth opportunities."
   → Your case: {why this does or doesn't fit}

📚 **Knowledge Builder Agent** (knowledge)
   Discovers, samples, and catalogues your data sources. Builds a
   structured ontology (entities, fields, relationships, PII flags)
   that other agents consume for smarter queries. Great as a "scout"
   agent in multi-agent teams or as a standalone data cataloguer.
   Example: "Scan our BigQuery datasets and build a data dictionary."
   → Your case: {why this does or doesn't fit}

🔧 **Custom Agent** (custom)
   Something that doesn't fit the above categories.
   → Only suggest if nothing else fits

Based on your requirements, I'd recommend: **{type}**
because {specific reason tied to THEIR problem, not generic}.

Does this feel right?
  [A] Tell me more about the options — explain the differences
  [C] Yes, let's go with that
  [X] Actually, I think it's more like {different type}

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them confirm or redirect.

### Knowledge Agent Recommendation Triggers

> ⚠️ **PROACTIVE RECOMMENDATION REQUIRED.** Even if the user didn't
> ask for a Knowledge Agent, you MUST recommend one (as primary or
> companion agent) when ANY of these signals appear in Discovery:

**Recommend as PRIMARY agent type when the user's task is:**
- Building a data dictionary, data catalog, or schema registry
- Creating an ontology or taxonomy from raw data
- Scanning/sampling databases or data lakes to understand structure
- Building a metadata layer for other agents to consume

**Recommend as COMPANION agent (suggest multi-agent) when the user's task involves:**
- Processing text that needs categorization (e.g., customer insights, support tickets, feedback)
- Working with data whose structure evolves or isn't well-defined
- Analyzing data where understanding the "shape" of the data is a prerequisite
- Building any agent that would benefit from a learned ontology/taxonomy
- Data understanding, pattern discovery, or sense-making across many documents

**How to surface this:**
If the user's Discovery answers match any companion triggers above
but they chose a different agent type (e.g., Analysis, Reasoning),
proactively add this after confirming their primary choice:

```
💡 **Recommendation:** Based on your data sources, a **Knowledge
Builder Agent** could be a valuable companion. It would:
  - {specific value for THEIR use case}
  - {second specific value}

This would mean upgrading to a **multi-agent system** — the Knowledge
Agent scouts and structures your data, then your {primary type} Agent
uses that structure to {do their main task}.

Would you like to explore this?
  [Y] Yes, let's consider a multi-agent approach
  [N] No, keep it as a single agent for now
  [L] Tell me more about how this would work
```

> If the user says [Y], route to `step-02-decompose.md` for
> multi-agent team design. Update `systemType` to `multi_agent`.

### 2. Introduce workflow patterns

Once the agent type is confirmed, present 3-5 relevant workflow
patterns. Use the signal map above to filter.

**IMPORTANT:** Only present the foundation patterns (001-008) as
primary choices, since those have code generation support. Mention
system/advanced patterns as "add-ons" if relevant.

```
Now let's talk about HOW your agent should work — the "workflow
pattern." Think of this as the agent's strategy for getting things done.

Here are the best fits for your {agent type} agent:

{Present 3-5 patterns from the catalogue, each with:}
  📋 **{Pattern Name}** — {one-line analogy}
     How it works: {2 sentences, simple language}
     Best when: {specific match to their requirements}
     Complexity: {Low ⭐ / Medium ⭐⭐ / High ⭐⭐⭐}
     Example flow: {from the pattern's examples field}
     ✅ Good: {from pattern's pros}
     ⚠️ Watch out: {from pattern's cons}

For your use case, I'd recommend: **{pattern}**
Here's why: {2-3 sentences of specific reasoning tied to their
stated problem, data sources, and constraints — not generic}

{If relevant, mention combinable patterns:}
We could also layer in {system/advanced pattern} for {benefit}.

**Reliability patterns I'll include automatically:**

Based on your complexity level, these reliability patterns will be
configured in the Architecture phase:

  ✅ **Retry with Backoff** (PATTERN-015) — built into every agent
  ✅ **Circuit Breaker** (PATTERN-014) — protects against cascade failures
  {If output needs structure:}
  ✅ **Output Validation** — Pydantic-based structured output parsing
  {If multi-step or multi-agent:}
  ✅ **Self-Consistency** (PATTERN-025) — confidence scoring on outputs
  {If compliance enterprise:}
  ✅ **Guardrails** (PATTERN-033) — input/output validation rules

These will be presented as recommendations you can accept, tune, or
skip in the Frameworks step.

What do you think?
  [A] Ask me more about any of these
  [D] Dig deeper — explore creative approaches (optional brainstorming)
  [C] Let's go with your recommendation
  [X] I think a different pattern would be better

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 3. If they want to explore more patterns

If the user asks about additional patterns, group them by category:

```
Sure! AOB has 60 patterns total, organized into 6 tiers:

Foundation (8) — The core patterns with full code generation:
  {list the 8 foundation patterns as bullet points}

System (14) — Reliability and infrastructure patterns:
  {list relevant system patterns}

Advanced (14) — Sophisticated AI techniques:
  {list relevant advanced patterns}

Agent Archetypes (10) — What the agent IS:
  {list relevant agent patterns}

Protocol & Infrastructure (9) — Enterprise ADK patterns:
  {list relevant protocol patterns: A2A, MCP, Routing, Safety, Memory, etc.}

Prompt Engineering & Trust (5) — Prompt safety and reliability:
  {list relevant prompt engineering patterns: Generated Knowledge, ART, Deep Agent, LLM-as-Judge, Adversarial Defense}

Would you like me to explain any of these in detail?
```

Present these ONLY if asked — don't overwhelm the user.

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentStep: 2
  decisions:
    agentType: "{confirmed type}"
    agentTypeConfirmed: true
    recommendedPatterns: ["{pattern1}", "{pattern2}", "{pattern3}"]
    selectedPattern: "{the pattern the user explicitly confirmed}"
    patternConfirmed: true
    patternReasoning: "{why these patterns were recommended}"

ideation:
  agentType: "{confirmed type}"
```

---

## ➡️ Next Step

> ⚠️ **MANDATORY GATE:** Do NOT proceed until the user has **explicitly
> confirmed** BOTH their agent type AND their chosen workflow pattern.
> "Has seen" is NOT enough — the user must actively select or approve.
> If they haven't confirmed, ask them directly:
> `"Before we move on — can you confirm you're happy with {agent type}
> and {workflow pattern}? [C] Confirm  [X] Change something"`  [P] Pause
> `[PT] Challenge Phase 2 choices before moving on`

> **MENU LOOP:** If the user asks a question instead of choosing an option,
> answer their question using content from THIS file, then re-present the
> same menu options. Do not advance until the user makes an explicit choice.

> 🛑 **STOP and WAIT for explicit confirmation.**

Only after the user has confirmed BOTH agent type and workflow pattern:

- If user selected **[C]** (confirmed pattern) **AND** `systemType == multi_agent`:
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
  → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/02-ideation/step-02-decompose.md` — do NOT proceed from memory
  (Define agent roles, topology, and communication channels)
- If user selected **[D]** (dig deeper — explore creatively):
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
  → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/02-ideation/step-03-creative.md` — do NOT proceed from memory
- If user selected **[C]** (confirmed pattern) **AND** `systemType == single_agent`:
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
  → 📂 **LOAD, READ ENTIRE, EXECUTE:** `.github/skills/aob-wizard/wizard-steps/02-ideation/step-04-recommend.md` — do NOT proceed from memory
- If user selected **[X]** (different pattern):
  → Stay in this step and re-present options based on their feedback

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
