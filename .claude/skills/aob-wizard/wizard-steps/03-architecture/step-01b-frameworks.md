# Phase 3 — Architecture: Step 1b — Framework & Reliability Selection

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
> `READING: step-01b-frameworks.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 3 — Architecture > Step 1b: Framework & Reliability`
> 2. Present framework options with full explanations (Rule 3b)
> 3. Cover ALL 5 framework decisions: FrameworkChoice, WorkflowEngine,
>    OutputParsingStrategy, ResilienceStrategy, MemoryStrategy
> 4. Present ONE decision at a time, STOP and WAIT for each
> 5. Do NOT open `core/` Python files — trust the module references below
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Choosing frameworks without presenting alternatives with trade-offs
> - ❌ Presenting all 5 decisions at once (one at a time)
> - ❌ Skipping resilience or memory strategy decisions
> - ❌ Opening `core/retry.py` or `core/memory.py` source files
> - ❌ Improvising framework options not in this file
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Choose the core frameworks, output parsing, resilience,
> and memory strategies that your generated agent will actually use in
> code.  These decisions directly control which imports appear, how
> LLM output is structured, and how failures are handled.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/models/agent_models.py` → Five new framework enums:
>
>   | Enum | Values | Default |
>   |------|--------|---------|
>   | `FrameworkChoice` | `langchain`, `google_adk`, `raw_rest`, `mix` | `langchain` |
>   | `WorkflowEngine` | `langgraph`, `langchain_lcel`, `adk_workflow`, `custom` | `langgraph` |
>   | `OutputParsingStrategy` | `pydantic_parser`, `structured_output`, `json_manual`, `none` | `pydantic_parser` |
>   | `ResilienceStrategy` | `tenacity`, `builtin_retry`, `both`, `none` | `both` |
>   | `MemoryStrategy` | `conversation_buffer`, `conversation_summary`, `semantic_memory`, `persistent_kv`, `none` | `conversation_buffer` |
>
>   Plus `AgentConfig` fields: `framework_choice`, `workflow_engine`,
>   `output_parsing`, `resilience_strategy`, `memory_strategy`,
>   `enable_circuit_breaker`, `prompt_architecture`.
>
> - `core/retry.py` → `CircuitBreaker`, `CircuitBreakerState`,
>   `CircuitBreakerError` — Open/half-open/closed state machine with
>   configurable failure threshold, recovery timeout, sliding window.
>
> - `core/config.py` → Framework default settings:
>
>   | Setting | Env Var | Default |
>   |---------|---------|---------|
>   | `default_framework` | `ENTERPRISE_AGENT_DEFAULT_FRAMEWORK` | `langchain` |
>   | `default_workflow_engine` | `ENTERPRISE_AGENT_DEFAULT_WORKFLOW_ENGINE` | `langgraph` |
>   | `default_output_parsing` | `ENTERPRISE_AGENT_DEFAULT_OUTPUT_PARSING` | `pydantic_parser` |
>   | `default_resilience_strategy` | `ENTERPRISE_AGENT_DEFAULT_RESILIENCE_STRATEGY` | `both` |
>   | `default_memory_strategy` | `ENTERPRISE_AGENT_DEFAULT_MEMORY_STRATEGY` | `conversation_buffer` |
>   | `enable_circuit_breaker` | `ENTERPRISE_AGENT_ENABLE_CIRCUIT_BREAKER` | `true` |
>   | `circuit_breaker_failure_threshold` | `ENTERPRISE_AGENT_CIRCUIT_BREAKER_FAILURE_THRESHOLD` | `5` |
>   | `circuit_breaker_recovery_timeout` | `ENTERPRISE_AGENT_CIRCUIT_BREAKER_RECOVERY_TIMEOUT` | `30.0` |

---

## How This Step Works

For each of the 5 framework decisions below, present the
**recommendation** with a brief rationale, then offer four actions:

```
[RR] Re-recommend — explain why this is the best choice
[E]  Explain more — show pros/cons and complexity comparison
[C]  Accept recommendation
[P]  Pick myself — show all options and let me choose
```

> 🛑 **CRITICAL: Never Auto-Advance.**  After each decision, STOP and
> WAIT for the user to explicitly respond before moving to the next.

---

## Decision 1 of 5 — Core LLM Framework

### Recommendation Logic

Present based on what the user has already chosen:

| Context | Recommendation | Rationale |
|---------|---------------|-----------|
| User's LLM backend is Vertex AI | **Google ADK** ⭐⭐ | Native Vertex AI integration, declarative agents, built-in grounding, Google-maintained — tightest fit for GCP-primary teams |
| User is deep in GCP but wants ecosystem | **Google ADK** ⭐ | ADK + MCP tools gives you GCP-native agents with broad tool access |
| User wants max ecosystem / community | **LangChain** | Richest ecosystem — ChatPromptTemplate, PydanticOutputParser, 700+ tools, huge community |
| User wants minimal deps | **raw_rest** | Direct Google GenAI SDK or REST — zero abstraction overhead |
| User wants best of both | **mix** | Use LangChain for prompts + ADK for tool-use, or any combination |

### Present to User

**If llmBackend == "vertex_ai" (most users):**

```
**Decision 1/5 — Core LLM Framework**

Based on your Vertex AI backend, I recommend: **Google ADK** ⭐⭐

Why: Google's Agent Development Kit is purpose-built for Vertex AI
and Gemini. Your agents are declared, not coded — you define an
Agent() with a name, model, instruction, and tools. ADK handles:
  • Native Vertex AI authentication (just set GOOGLE_GENAI_USE_VERTEXAI=TRUE)
  • Built-in Google Search grounding
  • Tool functions with docstring-driven schemas (no boilerplate)
  • Multi-agent composition (SequentialAgent, ParallelAgent, LoopAgent)
  • MCP tool server integration
  • A2A protocol for agent-to-agent communication

Complexity: ★★☆☆☆ (declarative — less code than class-based frameworks)

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

**If llmBackend != "vertex_ai" or user has other preferences:**

```
**Decision 1/5 — Core LLM Framework**

Based on your choices so far, I recommend: **LangChain**

Why: LangChain gives you ChatGoogleGenerativeAI for Gemini access,
ChatPromptTemplate for structured prompts, PydanticOutputParser for
reliable structured output, and 700+ community tool integrations.
It's the most battle-tested framework for production LLM agents.

Complexity: ★★☆☆☆ (moderate — adds ~3 dependencies)

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user response.**

### If [E] — Explain All Options

> **MUST PRESENT** -- Show the full framework comparison table below.
> Do NOT summarize or recommend without showing the comparison first.

```
**Framework Comparison:**

| Framework | Complexity | Dependencies | Strengths | Tradeoffs |
|-----------|-----------|-------------|-----------|-----------|
| **LangChain** ⭐ | ★★☆☆☆ | langchain, langchain-google-genai | Prompt templates, output parsers, tool calling, huge ecosystem | Abstraction overhead, fast-moving API |
| **Google ADK** | ★★☆☆☆ | google-adk | Native Gemini integration, built-in grounding, Google-maintained | Newer, smaller community, Gemini-focused |
| **Raw REST/SDK** | ★☆☆☆☆ | google-generativeai | Full control, minimal dependencies, no abstraction | More boilerplate, build your own parsers |
| **Mix** | ★★★☆☆ | varies | Best-of-breed per component | More complexity, multiple paradigms to learn |

Which would you like?  [1] LangChain  [2] Google ADK  [3] Raw REST  [4] Mix
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

### If User Selects [4] Mix — Component Mapping

> The `mix` option lets users combine the best of each framework per
> component. Present this sub-configuration immediately after they
> select Mix.

```
**Mix Mode — Component Framework Mapping**

Great choice! Mix mode lets you pick the best framework for each layer.
For each component, choose which framework handles it:

| Component | Options | Recommended |
|-----------|---------|-------------|
| **Orchestration** (multi-agent routing) | [A] ADK — SequentialAgent/ParallelAgent/LoopAgent  [L] LangGraph — StateGraph with conditional edges  [C] Custom | ADK if Vertex AI; LangGraph otherwise |
| **Tool Layer** (function calling) | [A] ADK — plain Python functions with docstrings  [L] LangChain — @tool decorator + args_schema  [W] Raw — manual function dispatch | ADK (simplest schema); LangChain (richest ecosystem) |
| **Prompt Engineering** (system prompts) | [A] ADK — instruction param with {var} templates  [L] LangChain — ChatPromptTemplate + SystemMessage  [W] Raw — f-strings | LangChain (most flexible); ADK (simplest) |
| **Output Validation** | [P] Pydantic (shared — works with both ADK output_schema and LangChain PydanticOutputParser)  [J] JSON manual | Pydantic (universal) |

For each row, pick a letter:  Orchestration?  Tool Layer?  Prompt?  Output?

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user to choose per-component frameworks.**

> **Bridge Tips for Mix Users:**
>
> - **LangChain tools → ADK**: Remove `@tool` decorator, ensure Google-style
>   docstring with `Args:` block, add type hints → works as ADK `FunctionTool`.
> - **ADK tools → LangChain**: Wrap with `@tool` decorator or
>   `StructuredTool.from_function(your_adk_func)`.
> - **Pydantic is the bridge**: Both ADK's `output_schema` and LangChain's
>   `PydanticOutputParser` accept the same `BaseModel` class — define once,
>   use in either framework.
> - **LangGraph + ADK**: Use LangGraph for complex stateful routing, then
>   invoke ADK agents as nodes via `AgentTool` or direct function calls.

Save the per-component choices as `architecture.mixConfig` (see save section).

---

## Decision 2 of 5 — Workflow Engine

### Recommendation Logic

| Context | Recommendation | Rationale |
|---------|---------------|-----------|
| ADK framework chosen | **ADK Workflow** ⭐⭐ | SequentialAgent/ParallelAgent/LoopAgent — stays in ADK ecosystem, native Vertex AI |
| ADK + complex cycles needed | **ADK Workflow** | ADK handles cycles via LoopAgent; if truly complex, consider LangGraph |
| LangChain + multi-agent | **LangGraph** ⭐⭐ Highly Recommended | State-machine workflows with checkpointing, human-in-the-loop, cycles |
| LangChain + simple chaining | **LangChain LCEL** | Expression Language is simpler for linear pipelines |
| User wants full control | **Custom** | Hand-roll the orchestration |

### Present to User

**If frameworkChoice == "google_adk":**

```
**Decision 2/5 — Workflow Engine**

Recommendation: **ADK Workflow** ⭐⭐

Why: Since you chose Google ADK, the natural workflow engine is ADK's
built-in agent composition. ADK gives you three workflow agent types:

  • **SequentialAgent** — runs sub-agents in order (pipeline topology)
  • **ParallelAgent** — runs sub-agents concurrently (fan-out/fan-in)
  • **LoopAgent** — repeats sub-agents until exit condition (reflection, iteration)

These compose naturally — a SequentialAgent can contain a ParallelAgent
step, or a LoopAgent can wrap a sequence.  No extra dependencies.

Complexity: ★☆☆☆☆ (declarative — just list sub_agents)

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

**If frameworkChoice == "langchain":**

> **💡 LangGraph = LangChain's Workflow Engine:**
> LangGraph is LangChain's stateful workflow/orchestration layer — think
> of it as the LangChain equivalent of ADK's `SequentialAgent`/`LoopAgent`/
> `ParallelAgent`. Use LangGraph when you need checkpointing, cycles,
> human-in-the-loop, or conditional branching. For simple linear chains,
> plain LCEL is sufficient.

```
**Decision 2/5 — Workflow Engine**

Recommendation: **LangGraph** ⭐⭐ Highly Recommended

Why: LangGraph is the industry standard for agent workflows. It gives
you a state machine with full checkpointing (resume after failures),
built-in human-in-the-loop gates, conditional routing, and parallel
execution — all with visual debugging via LangSmith.

{if multi-agent}: This is *especially* important for your multi-agent
system. LangGraph's StateGraph is purpose-built for supervisor →
worker coordination, and it's what powers most production multi-agent
deployments.

Complexity: ★★☆☆☆ (built on top of LangChain)

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user response.**

### If [E] — Explain All Options

```
**Workflow Engine Comparison:**

| Engine | Complexity | Best For | Strengths | Tradeoffs |
|--------|-----------|----------|-----------|-----------|
| **LangGraph** ⭐⭐ | ★★☆☆☆ | Multi-agent, cycles, complex flows | Checkpointing, human-in-the-loop, conditional edges, visual debug | Requires LangChain core |
| **LangChain LCEL** | ★☆☆☆☆ | Simple pipelines | Clean pipe syntax, easy to read | No cycles, no checkpoints, limited branching |
| **ADK Workflow** | ★★☆☆☆ | GCP-native orchestration | Native Gemini, Google-maintained | Newer ecosystem, less community content |
| **Custom** | ★★★★☆ | Full control | No framework lock-in | Write everything yourself |

Which would you like?  [1] LangGraph  [2] LCEL  [3] ADK Workflow  [4] Custom
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

## Decision 2b — ADK Sub-Decisions (only if frameworkChoice == "google_adk")

> **Skip this section** if the user chose LangChain or raw_rest.
> **If mix:** Show this section only if the user chose ADK for
> the Orchestration component in their mix configuration.
> These sub-decisions configure ADK-specific features that affect
> code generation in Phase 5 (Templates J–M).

### 2b-1: ADK Workflow Agent Type (multi-agent only)

> **Skip** if `systemType == "single_agent"`.

```
**ADK Workflow Agent Type**

Your multi-agent topology is "{topology}". In ADK, this maps to:

| Your Topology | ADK Agent Type | How It Works |
|---------------|---------------|--------------|
| pipeline | **SequentialAgent** | Runs sub-agents in declared order |
| supervisor | **SequentialAgent** | Coordinator runs sub-agents, reviews output |
| swarm | **ParallelAgent** | Runs sub-agents concurrently, merges results |
| hierarchical | **Nested Agents** | Coordinators with sub-coordinators |
| reflection | **LoopAgent** | Repeats until reviewer approves |

Based on your {topology} topology, I'll use: **{mapped_agent_type}**

  [C] Accept

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 2b-2: MCP Tool Servers

```
**MCP (Model Context Protocol) — External Tool Servers**

MCP lets your agent connect to external tool servers. Common examples:
  • Database tools (BigQuery MCP Toolbox)
  • File system tools
  • API connectors
  • Custom enterprise tools

Do you want to connect MCP tool servers?
  [Y] Yes — I'll specify server(s)
  [N] No — my tools are all local Python functions
  [E] Explain MCP

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

If [Y], ask:
```
List your MCP servers (one per line):
  Format: {name}, {transport: stdio|sse}, {command or URL}
  Example: bigquery-tools, stdio, npx @google-cloud/mcp-toolbox

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```
> 🛑 **STOP and WAIT.**

### 2b-3: A2A Protocol

```
**A2A (Agent-to-Agent Protocol)**

A2A lets your agent advertise itself to other agents via an Agent Card
(JSON at /.well-known/agent.json). Other agents can discover and call
your agent's skills over HTTP.

This is useful if:
  • Your agent will be called by other teams' agents
  • You're building a multi-service agent mesh
  • You need inter-org agent communication

Enable A2A Agent Card generation?
  [Y] Yes — generate agent_card.json with my agent's skills
  [N] No — my agent works standalone
  [E] Explain A2A

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 2b-4: Grounding Source

```
**Grounding — Connect to real-time data**

ADK supports built-in grounding sources so your agent's responses
are backed by fresh, cited information:

  [1] **Google Search** — agent can search the web (via google_search tool)
  [2] **Vertex AI Search** — agent searches your own indexed data
  [3] **None** — agent uses only its training data + your tools

Which grounding source?

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### What to Save (ADK Sub-Decisions)

Update `project.yaml` → `architecture.adkConfig`:

```yaml
adkConfig:
  workflowAgentType: "{sequential | parallel | loop | custom | none}"
  enableA2A: {true | false}
  a2aAgentCardPath: "{agent_card.json if A2A enabled}"
  enableMCP: {true | false}
  mcpServers:
    - name: "{server_name}"
      transport: "{stdio | sse}"
      uri: "{command or URL}"
  groundingSource: "{google_search | vertex_ai_search | none}"
```

---

## Decision 3 of 5 — Structured Output Parsing

### Recommendation Logic

| Context | Recommendation | Rationale |
|---------|---------------|-----------|
| LangChain framework | **Pydantic Parser** | PydanticOutputParser generates format instructions, validates output, retries on parse failure |
| Raw REST / ADK | **Structured Output** | Use Gemini's native `response_schema` for guaranteed-valid JSON |
| User wants simple | **JSON Manual** | JSON.loads() + custom checks — minimal deps |
| Chat-only / no structure | **None** | Raw text is fine for conversational agents |

### Present to User

```
**Decision 3/5 — Structured Output Parsing**

Recommendation: **Pydantic Parser**

Why: LangChain's PydanticOutputParser lets you define your output as a
Pydantic model with Field descriptions and validators. It:
  • Auto-generates format instructions for the LLM prompt
  • Parses and validates the response against your schema
  • Automatically retries with corrective feedback on parse failure
  • Gives you typed Python objects, not raw dictionaries

Example of what gets generated:
```python
class AgentOutput(BaseModel):
    answer: str = Field(description="The main response")
    confidence: float = Field(ge=0, le=1, description="Confidence score")
    sources: List[str] = Field(default_factory=list)

parser = PydanticOutputParser(pydantic_object=AgentOutput)
```

Complexity: ★☆☆☆☆ (just define a Pydantic model)

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user response.**

### If [E] — Explain All Options

```
**Output Parsing Comparison:**

| Strategy | Complexity | Reliability | Strengths | Tradeoffs |
|----------|-----------|-------------|-----------|-----------|
| **Pydantic Parser** ⭐ | ★☆☆☆☆ | High (retry on failure) | Type-safe, auto-format instructions, validation | Requires LangChain |
| **Structured Output** | ★☆☆☆☆ | Very High (API-enforced) | Guaranteed valid JSON from API | Provider-specific, less flexible schema |
| **JSON Manual** | ★★☆☆☆ | Medium | No dependencies | Build your own validation, no auto-retry |
| **None** | ★☆☆☆☆ | N/A | Simplest | No structure, harder to process downstream |

Which would you like?
[1] Pydantic Parser  [2] Structured Output  [3] JSON Manual  [4] None

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

---

## Decision 4 of 5 — Resilience Strategy

### Recommendation Logic

| Context | Recommendation | Rationale |
|---------|---------------|-----------|
| Enterprise compliance | **Both** | Tenacity for transport retries + built-in engine for escalation |
| Standard / default | **Both** | Best reliability — defense in depth |
| User wants simple | **Tenacity** | Industry-standard @retry decorator, easy to understand |
| User wants framework control | **Built-in Retry** | Our RetryEngine with escalation manager, cost tracking |
| Prototype only | **None** | Skip retry for quick experiments |

### Present to User

```
**Decision 4/5 — Resilience Strategy**

Recommendation: **Both (Tenacity + Built-in Engine)**

Why: Defense in depth —
  • **Tenacity** handles transport-level retries with @retry decorator:
    exponential backoff, stop_after_attempt, custom wait strategies
  • **Built-in RetryEngine** handles application-level escalation:
    model upgrade on repeated failure, human review queue
  • **Circuit Breaker** protects downstream services from cascade
    failures (open → half-open → closed state management)

What gets generated:
```python
from tenacity import retry, stop_after_attempt, wait_exponential

@retry(
    stop=stop_after_attempt(3),
    wait=wait_exponential(multiplier=1, min=1, max=30),
    retry=retry_if_exception_type((TimeoutError, ConnectionError))
)
async def call_llm(prompt: str) -> str:
    ...
```

Complexity: ★★☆☆☆ (tenacity is a single dependency)

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user response.**

### Sub-decision: Circuit Breaker

After resilience strategy is confirmed, ask about circuit breaker:

```
**Circuit Breaker Protection**

The circuit breaker monitors consecutive failures to your LLM provider
and temporarily stops sending requests when the service is unhealthy:

  • **Closed** (normal) — requests pass through
  • **Open** (failing) — requests rejected immediately for 30s
  • **Half-open** (probing) — 1 test request allowed to check recovery

This prevents wasting API budget and prevents cascade failures in
multi-agent systems.

Default: **Enabled** (threshold: 5 failures, recovery: 30s)

  [C] Accept defaults  [T] Tune thresholds  [D] Disable

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user response.**

If [T] — Tune thresholds, ask:
- Failure threshold (default 5): How many consecutive failures before opening?
- Recovery timeout (default 30s): How long to wait before probing?
- Half-open max calls (default 1): How many probe requests?

---

## Decision 5 of 5 — Memory Strategy

### Recommendation Logic

| Context | Recommendation | Rationale |
|---------|---------------|-----------|
| Conversational agent | **Conversation Buffer** | Full history — simplest, works well for short sessions |
| Long-running sessions | **Conversation Summary** | Summarises old turns to stay within context window |
| Knowledge retrieval | **Semantic Memory** | Vector-based retrieval of relevant past context |
| Preferences / settings | **Persistent KV** | Key-value store for facts that survive restarts |
| Stateless / one-shot | **None** | No memory needed for single-turn agents |

### Present to User

```
**Decision 5/5 — Memory Strategy**

Based on your agent type, I recommend: **Conversation Buffer**

Why: Stores the full conversation history in memory so your agent has
complete context of the session. Works well for conversations up to
~50 turns before hitting context limits.

For longer sessions, Conversation Summary automatically condenses
older turns to keep you within the model's context window.

  [RR] Re-recommend  [E] Explain all options  [C] Accept  [PM] Pick myself

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT for user response.**

### If [E] — Explain All Options

```
**Memory Strategy Comparison:**

| Strategy | Context Usage | Persistence | Best For | Tradeoffs |
|----------|-------------|-------------|----------|-----------|
| **Conv. Buffer** ⭐ | Full history | Session | Short conversations | Can exceed context window |
| **Conv. Summary** | Compressed | Session | Long conversations | Loses detail in summaries |
| **Semantic Memory** | Relevant chunks | Persistent | Knowledge retrieval | Needs embedding model |
| **Persistent KV** | Key lookups | Persistent | User preferences, facts | Not conversational |
| **None** | Zero | None | One-shot tasks | No context between turns |

Which would you like?
[1] Buffer  [2] Summary  [3] Semantic  [4] Persistent KV  [5] None

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

---

## Summary & Confirmation

After all 5 decisions (+ ADK sub-decisions if applicable) are made, present the complete summary:

```
**Framework Selection Summary**

| Decision | Your Choice |
|----------|------------|
| Core Framework | {framework_choice} |
| Workflow Engine | {workflow_engine} |
| Output Parsing | {output_parsing} |
| Resilience | {resilience_strategy} |
| Circuit Breaker | {enabled/disabled, thresholds} |
| Memory | {memory_strategy} |
{if google_adk:
| ADK Workflow Type | {workflowAgentType} |
| MCP Tool Servers | {enabled/disabled, server count} |
| A2A Protocol | {enabled/disabled} |
| Grounding Source | {groundingSource} |
}
{if mix:
| Mix — Orchestration | {mixConfig.orchestration} |
| Mix — Tool Layer | {mixConfig.toolLayer} |
| Mix — Prompts | {mixConfig.promptEngineering} |
| Mix — Output | {mixConfig.outputValidation} |
}{if mix AND mixConfig.orchestration == "google_adk":
| ADK Workflow Type | {workflowAgentType} |
| MCP Tool Servers | {enabled/disabled, server count} |
| A2A Protocol | {enabled/disabled} |
| Grounding Source | {groundingSource} |
}

These choices will directly control:
  ✅ Which imports appear in your generated code
  ✅ How LLM output is parsed and validated
  ✅ How failures are retried and escalated
  ✅ How conversation context is managed
  ✅ Which dependencies go in requirements.txt
{if google_adk:
  ✅ Which ADK agent types are used (Agent, SequentialAgent, etc.)
  ✅ Whether MCP tool servers are wired up
  ✅ Whether an A2A Agent Card is generated
  ✅ Which grounding source backs your agent's responses
}
{if mix:
  ✅ Which components use ADK vs LangChain vs Raw REST
  ✅ Bridge code to connect cross-framework components
  ✅ Pydantic models shared across ADK output_schema and LangChain parsers
}{if mix AND mixConfig.orchestration == "google_adk":
  ✅ Which ADK agent types are used (Agent, SequentialAgent, etc.)
  ✅ Whether MCP tool servers are wired up
  ✅ Whether an A2A Agent Card is generated
  ✅ Which grounding source backs your agent's responses
}

  [C] Confirm all — proceed to tool selection
  [PT] Challenge Phase 3 choices before moving on
  [P] Pause — save progress and pick up later
  [N] I want to change a decision (specify which #)
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT for user confirmation.**

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentStep: "01b"
  decisions:
    frameworkChoice: "{langchain | google_adk | raw_rest | mix}"
    workflowEngine: "{langgraph | langchain_lcel | adk_workflow | custom}"
    outputParsing: "{pydantic_parser | structured_output | json_manual | none}"
    resilienceStrategy: "{tenacity | builtin_retry | both | none}"
    enableCircuitBreaker: true
    circuitBreakerConfig:
      failureThreshold: 5
      recoveryTimeout: 30
      halfOpenMaxCalls: 1
    memoryStrategy: "{conversation_buffer | conversation_summary | semantic_memory | persistent_kv | none}"
    # ADK sub-decisions (when frameworkChoice == google_adk or mix with ADK orchestration)
    adkConfig:
      workflowAgentType: "{sequential | parallel | loop | custom | none}"
      enableA2A: false
      a2aAgentCardPath: ""
      enableMCP: false
      mcpServers: []
      groundingSource: "{google_search | vertex_ai_search | none}"
    # Mix mode per-component mapping (only when frameworkChoice == mix)
    mixConfig:
      orchestration: "{google_adk | langgraph | custom}"  # which framework handles routing
      toolLayer: "{google_adk | langchain | raw_rest}"    # which framework handles tools
      promptEngineering: "{google_adk | langchain | raw_rest}"  # which handles prompts
      outputValidation: "{pydantic | json_manual}"         # shared — Pydantic works with both
```

---

## ➡️ Next Step

> 🛑 **STOP and WAIT.** Ask the user to confirm before proceeding:
> `"Framework choices are locked in. Ready to select tools?
> [C] Yes, let's pick tools  [E] I want to change something"`  [P] Pause
> `[PT] Challenge Phase 3 choices before moving on`

Only after the user explicitly confirms with **[C]**:

1. Update `project.yaml` → `step: 2`
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
2. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/03-architecture/step-02-tools.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise tool selection.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
