# Phase 3 — Architecture: Step 2 — Tools & Integrations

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
> `READING: step-02-tools.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 3 — Architecture > Step 2: Tools & Integrations`
> 2. Present the 5 built-in tools from this file with descriptions
> 3. Ask about custom tool needs based on the user’s data sources
> 4. Map data flow through the agent using the patterns in this file
> 5. Do NOT open `core/tools/` Python files — trust the module references below
> 6. STOP and WAIT after presenting tool options
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Inventing tools not in the built-in list or user requirements
> - ❌ Skipping data flow mapping
> - ❌ Opening `core/tools/*.py` or `core/agentic_utils.py` source files
> - ❌ Selecting tools without explaining each one (Rule 3b)
> - ❌ Moving to enterprise features before tool selection is confirmed
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block

> **Purpose:** Decide what tools the agent needs to interact with
> external systems (databases, APIs, files, etc.) and how data flows
> through the agent.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/tools/` — 5 built-in tools, each implementing the `Tool` interface:
>
>   | Tool | File | Input | Output | Dependencies |
>   |------|------|-------|--------|-------------|
>   | `calculator` | `calculator.py` | math expression string | numeric result | None (uses AST) |
>   | `execute_code` | `code_executor.py` | Python code string | stdout + return value | None (sandboxed) |
>   | `read_file` | `file_reader.py` | file path | file contents | None |
>   | `http_get` / `http_post` | `http_request.py` | URL + optional body | response JSON/text | `httpx` |
>   | `web_search` | `web_search.py` | query string | list of results | Google CSE API key (mock fallback) |
>
> - `core/agentic_utils.py` → Tool system architecture:
>   ```python
>   # Every tool follows this interface:
>   class Tool:
>       name: str           # unique tool identifier
>       description: str    # what the LLM sees (plain English)
>       parameters: dict    # JSON Schema for input validation
>       callable: Callable  # the actual function to call
>
>   # Register tools with the decorator:
>   @tool(name="my_tool", description="Does X")
>   def my_tool(param: str) -> str:
>       return result
>
>   # ToolRegistry manages all tools for an agent:
>   registry = ToolRegistry()
>   registry.register(my_tool)
>   registry.dispatch("my_tool", {"param": "value"})
>   ```
>
>   Additional utilities in `agentic_utils.py`:
>   - `ChatHistory(max_turns=20)` — multi-turn context with buffer
>   - `FixedFirstChatHistory(max_turns=20)` — pins first message
>     (system prompt) during rotation
>   - `build_prompt(role, text, tag=None)` — wraps text with
>     role/tag XML markers for structured prompts
>   - `extract_tag_content(text, tag)` → `TagContentResult`
>     dataclass — extracts content between XML-like tags
>   - `get_fn_signature(fn)` — introspects function for JSON Schema
>   - `validate_arguments(fn, args)` — type coercion + validation
>   - `update_chat_history(history, role, content)` — helper
>   - `ToolRegistry._emit_record()` — emits `ToolCallRecord` for
>     enterprise logging on every tool dispatch
>
> - `core/knowledge/` — if BigQuery/data discovery was identified:
>   - `KnowledgeAgent.learn_bigquery_tables(project, dataset, tables)`
>   - `KnowledgeAgent.learn_directory(path)` — for local files
>   - `sampler.py` functions: `sample_csv()`, `sample_json()`,
>     `sample_jsonl()`, `sample_parquet()`, `sample_bigquery_table()`
>   - Auto-detects PII via `_PII_COLUMN_PATTERNS` (16 patterns)
>
> - `core/models/agent_models.py` → `ToolDefinition` dataclass for
>   declaring tools in the agent config YAML.

---

## Instructions

### 1. Present tool options based on data sources

Reference what was learned in Discovery Step 3 (data sources):

```
Your agent needs to interact with the outside world. Based on what
you told me about your data sources, here are the tools I'd recommend:
```

> **MUST PRESENT** -- Show this data-source-to-tool mapping table in full.

**Map data sources to tools:**

| Data Source | Recommended Tool | Built-in? |
|-------------|-----------------|-----------|
| BigQuery tables | BigQuery query tool | Custom (we'll create it) |
| CSV/JSON files | `file_reader` | ✅ Yes |
| REST APIs | `http_request` | ✅ Yes |
| Web search | `web_search` | ✅ Yes |
| Math/calculations | `calculator` | ✅ Yes |
| Run Python code | `code_executor` | ✅ Yes |
| Database (PostgreSQL, etc.) | Database query tool | Custom |
| Slack/Email/Notifications | Notification tool | Custom |

> 💡 **ADK Tip:** If you chose Google ADK as your framework, ADK provides
> built-in tools for Google Search grounding (`google_search`) and code
> execution out of the box. These replace AOB's `web_search` and
> `code_executor` tools with Gemini-native function calling and automatic
> parameter validation. ADK also supports MCP tool servers for connecting
> to external databases and APIs.

```
For your agent, I recommend these tools:

✅ Built-in (ready to use):
  - [tool 1] — [why they need it]
  - [tool 2] — [why they need it]

🔧 Custom (I'll create for you):
  - [tool 3] — [what it does for their use case]

❌ Not needed:
  - [tool 4] — [why not relevant]

Does this look right? Any tools missing?
  [A] Tell me more about what these tools do
  [C] Looks good
  [+] I need another tool not listed

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 2. If BigQuery — offer Knowledge Discovery

If the user identified BigQuery as a data source and hasn't done
knowledge discovery yet:

```
💡 Since you're using BigQuery, I'd recommend running AOB's
   Knowledge Discovery before we finalize the architecture.

   It will:
   ✅ Connect to your BigQuery tables
   ✅ Sample a few rows (read-only — no changes)
   ✅ Map out all columns, types, and relationships
   ✅ Detect any sensitive data (PII)
   ✅ Build an ontology (a structured understanding of your data)

   This helps me design a much better agent because I'll understand
   exactly what data is available.

   Requirements:
   - Python 3.10+
   - google-cloud-bigquery package
   - GCP credentials (your Google account or service account)

   Want to do this now?
     [Y] Yes, let's discover my tables (requires Python)
     [D] Describe the tables manually instead
     [L] Later — let's keep going and come back to this

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

If they choose [Y], guide them through:
```
Run this in your terminal:
  pip install google-cloud-bigquery
  aob knowledge-learn --source bigquery \
    --project {their_project} \
    --dataset {their_dataset} \
    --tables {table1},{table2}

This will create a knowledge file with your table structure.
```

If they choose [D], ask them to describe each table:
```
Tell me about each table:

Table: {table_name}
  - What's in it? (What does each row represent?)
  - Key columns: (List the important ones)
  - How big is it? (Rows? Updated how often?)
```

### 3. Define the data flow

```
Let's map out how data flows through your agent:

[Where data comes from]
        ↓
  ┌─────────────────┐
  │   YOUR AGENT     │
  │                   │
  │  1. [first step] │
  │  2. [next step]  │
  │  3. [next step]  │
  └─────────────────┘
        ↓
[Where results go]

Here's my understanding of your data flow:

  📥 Input: [specific input based on their data sources]
  🔄 Processing:
    Step 1: [what happens first]
    Step 2: [what happens next]
    Step 3: [what produces the output]
  📤 Output: [specific output based on their requirements]

Does this flow make sense?
  [A] Ask me more
  [C] Yes, this is right
  [X] Let me correct something

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 4. Configure selected tools

For each tool the user selected, walk through its specific
configuration. Only show the subsections that apply.

#### If HTTP tools (http_get / http_post)

```
Let's configure the HTTP tool for your API integration.

  Base URL: What's the API endpoint?
    e.g., https://api.example.com/v1

  Authentication method:
    [1] API Key (header or query parameter)
    [2] OAuth2 / Bearer Token
    [3] Basic Auth (username:password)
    [4] Service Account / JWT
    [5] No authentication needed

  Request timeout:
    [1] 10 seconds (fast APIs)
    [2] 30 seconds (default — most APIs)
    [3] 60 seconds (slow APIs, large responses)
    [4] Custom: ___ seconds

  Retry on failure:
    [Y] Yes — retry transient errors (5xx, timeouts)
    [N] No — fail immediately on error

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

If API key or OAuth:
```
Where should credentials be stored?

  AOB uses environment variables with the ENTERPRISE_AGENT_ prefix.
  Your .env file will include:

  For API Key:
    ENTERPRISE_AGENT_API_KEY={your_key}
    ENTERPRISE_AGENT_API_KEY_HEADER=X-API-Key  (or Authorization)

  For OAuth2:
    ENTERPRISE_AGENT_OAUTH_CLIENT_ID={client_id}
    ENTERPRISE_AGENT_OAUTH_CLIENT_SECRET={client_secret}
    ENTERPRISE_AGENT_OAUTH_TOKEN_URL={token_endpoint}

  ⚠️ NEVER hardcode credentials in code. Always use .env or
  secrets management (see PRODUCTION.md for production setup).

  [C] Got it, continue

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

#### If BigQuery tool (custom)

```
Let's configure your BigQuery query tool.

  GCP Project: {project from Discovery Step 3}
  Dataset: {dataset from Discovery Step 3}
  Tables: {tables from Discovery Step 3}

  Query cost guards (prevents expensive runaway queries):

    Maximum bytes scanned per query:
      [1] 1 GB (strict — good for development)
      [2] 10 GB (moderate — typical production)
      [3] 100 GB (permissive — large datasets)
      [4] No limit (⚠️ not recommended)

    Query timeout:
      [1] 30 seconds
      [2] 60 seconds (default)
      [3] 300 seconds (complex queries)

    Dry run before execute:
      [Y] Yes — estimate cost before running (safer, slightly slower)
      [N] No — run queries directly

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

#### If custom tools needed

```
For your custom tool ({tool_name}), I'll create it using AOB's
@tool decorator pattern. Let me understand what it needs:

  1. What does this tool do in one sentence?
     ___

  2. What input does it take?
     e.g., "a customer ID", "a SQL query", "a JSON payload"
     ___

  3. What does it return?
     e.g., "a JSON object with customer details", "a status message"
     ___

  4. Does it need any external libraries?
     e.g., requests, pandas, boto3
     ___

  5. Does it need credentials?
     [Y] Yes — what kind? ___
     [N] No

I'll generate the tool in `tools/{tool_name}.py` using this pattern:

  @tool(name="{tool_name}", description="{description}")
  def {tool_name}(param: str) -> str:
      # implementation
      return result

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 4b. Tool Definition Quality Standards

> **Enterprise Best Practice:** Tool definitions are the primary interface
> between the LLM and external capabilities. The quality of your tool
> names, descriptions, and parameter schemas directly determines how
> reliably the agent selects and uses each tool.
> _Source: [promptingguide.ai/agents/function-calling](https://www.promptingguide.ai/agents/function-calling)_

**Tool Definition Quality Checklist:**

For every tool (built-in or custom), verify these dimensions before
proceeding to generation:

| # | Quality Dimension | ❌ Poor Example | ✅ Enterprise-Grade Example |
|---|------------------|----------------|----------------------------|
| 1 | **Name** | `do_stuff` | `query_customer_orders` — action verb + domain noun |
| 2 | **Description** | "Queries data" | "Execute a read-only SQL query against the orders table. Returns up to 100 rows. Use when the user asks about order history, returns, or shipment status." |
| 3 | **Parameter descriptions** | `query: str` (no description) | `query: str — The SQL SELECT statement. Must be read-only (no INSERT/UPDATE/DELETE). Maximum 500 characters.` |
| 4 | **Parameter constraints** | Unconstrained free text | Use enums: `format: Literal["json", "csv", "markdown"]` |
| 5 | **Return description** | (none) | "Returns dict with keys: rows (list[dict]), row_count (int), truncated (bool)" |
| 6 | **Usage context** | (none) | "Use this INSTEAD OF web_search when the user asks about internal company data." |

```
Let's review each of your tools against enterprise quality standards:

  Tool: {tool_name}
    ✅ Name: {assessment — is it action+noun?}
    ✅ Description: {assessment — specific enough? includes when-to-use?}
    ✅ Parameters: {assessment — types, constraints, descriptions?}
    ✅ Return value: {assessment — documented?}
    ✅ Usage context: {assessment — when to prefer this over alternatives?}

  {repeat for each tool}

  Any descriptions you'd like me to improve?
    [C] Looks good, continue
    [I] Improve the descriptions for me
    [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

**When to Use Which Tool (priority ordering):**

If the agent has multiple tools that could handle similar requests,
add explicit priority guidance:

```
Your agent has {N} tools. When tools overlap, the agent needs
to know which to try first. Let's set priorities:

  Tool priority order (most preferred → least preferred):
    1. {tool_a} — Use when: {specific condition}
    2. {tool_b} — Use when: {condition} AND {tool_a} is unavailable
    3. {tool_c} — Fallback for: {scenario}

  This priority order will be embedded in the system prompt so
  the LLM knows which tool to reach for first.

  Does this priority order look right?
    [C]  Yes
    [RO] Reorder — I want to change the priority

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

> 💡 **Token Awareness Tip:** Each tool definition consumes tokens in
> every API call — function declarations are sent with every request.
> A typical tool definition uses 50–150 tokens. For agents with 5+ tools,
> keep descriptions specific but concise. Ten verbose tools ≈ 1,500 tokens
> per call just for tool definitions — budget accordingly.
> _Source: [promptingguide.ai/agents/function-calling](https://www.promptingguide.ai/agents/function-calling)_

**Framework-Specific Tool Quality Notes:**

> **🔧 ADK — Docstring IS the Schema:**
> In Google ADK, tool definitions are auto-generated from **plain Python
> functions**. ADK reads the function name, docstring, type hints, and
> parameter names to build the OpenAPI schema sent to Gemini — no
> decorators or `FunctionDeclaration` boilerplate needed.
>
> ```python
> # ADK: This function IS the tool definition
> def query_customer_orders(
>     customer_id: str,
>     limit: int = 10,
> ) -> dict:
>     """Execute a read-only query for customer order history.
>
>     Use this when the user asks about orders, returns, or shipments.
>
>     Args:
>         customer_id: The unique customer identifier (e.g., "CUST-12345").
>         limit: Maximum number of orders to return. Default 10, max 100.
>
>     Returns:
>         dict with keys: orders (list[dict]), total_count (int),
>         truncated (bool).
>     """
>     return {"status": "success", "orders": [...], "total_count": 42}
> ```
>
> **Best practices for ADK tools:**
> - Use `Args:` block in Google-style docstring — ADK parses it
> - Keep parameter count low (≤5) — fewer params = higher accuracy
> - Use simple types: `str`, `int`, `float`, `bool`, `list[str]`
> - Return `dict` with a `"status"` key for reliable result signaling
> - Make tools `async def` for automatic parallel execution (ADK ≥1.10)
>
> _Source: [google.github.io/adk-docs/tools-custom/function-tools/](https://google.github.io/adk-docs/tools-custom/function-tools/)_

> **🔧 LangChain — `@tool` Decorator + `args_schema`:**
> LangChain auto-generates schemas similarly from docstrings and type
> hints, but adds the `@tool` decorator and optional `args_schema` for
> Pydantic-level validation:
>
> ```python
> from langchain_core.tools import tool
> from pydantic import BaseModel, Field
>
> class OrderQueryInput(BaseModel):
>     customer_id: str = Field(description="Unique customer ID")
>     limit: int = Field(default=10, ge=1, le=100)
>
> @tool(args_schema=OrderQueryInput)
> def query_customer_orders(customer_id: str, limit: int = 10) -> str:
>     """Execute a read-only query for customer order history.
>     Use when the user asks about orders, returns, or shipments."""
>     return json.dumps({"orders": [...], "total_count": 42})
> ```
>
> **Key difference:** LangChain tools return `str`; ADK tools return `dict`.
> LangChain's `args_schema` gives Pydantic validation with `Field(ge=1)` etc.

> **🔧 Mix Users — Bridge Pattern:**
> If you're using mix mode, you can write one function and wrap it for
> either framework:
> - ADK → LangChain: `StructuredTool.from_function(your_adk_func)`
> - LangChain → ADK: Remove `@tool`, add Google-style docstring with `Args:` block

---

### 5. Framework-Aware Tool Configuration

Based on the framework choice made in Step 1b, configure how tools
are wired into the agent:

#### If LangChain Framework

```
Since you chose LangChain, your tools will be wrapped as LangChain
tools for seamless integration with the agent executor:

  from langchain_core.tools import tool

  @tool
  def {tool_name}(param: str) -> str:
      """Tool description for the LLM."""
      return result

LangChain tools get:
  ✅ Automatic JSON Schema generation from type hints
  ✅ Built-in error handling and retries
  ✅ Direct integration with ChatGoogleGenerativeAI tool calling
  ✅ Enterprise logging via ToolCallRecord

No additional configuration needed — your existing tool selections
will be auto-wrapped.

  [C] Got it
  [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

#### If Google ADK Framework

```
Since you chose Google ADK, your tools are just plain Python functions —
ADK auto-generates the schema from your docstring, type hints, and
parameter names:

  # No decorator needed — just a well-documented function:
  def {tool_name}(param: str) -> dict:
      """Tool description for the LLM.

      Args:
          param: Description of what this parameter is.

      Returns:
          dict with keys: result (str), status (str).
      """
      return {"status": "success", "result": "..."}

  # Then register in your agent:
  agent = Agent(name="my_agent", tools=[{tool_name}])

ADK tools get:
  ✅ Auto schema from docstring + type hints (zero boilerplate)
  ✅ Native Gemini function calling
  ✅ Built-in grounding and safety via ToolContext
  ✅ Automatic parallel execution for async tools (v1.10+)
  ✅ MCP Tool Server support (connect external tool servers)
  ✅ In-tool guardrails via ToolContext (auth, PII, quotas)
  ✅ Vertex AI Search grounding (search your own documents)

💡 Vertex AI Tip: When deploying ADK agents to Vertex AI
Agent Engine, your tools are automatically registered and served
as managed endpoints. Vertex AI also provides built-in grounding
tools (Google Search, Vertex AI Search over your own data) that
require zero custom code.

💡 Performance Tip: Make your tool functions async (async def)
and ADK ≥1.10 will automatically execute independent tool calls
in parallel — no extra code needed.

  [C] Got it
  [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

#### If Mix Framework

```
Since you chose Mix mode, your tools will use the framework specified
in your mixConfig.toolLayer setting:

  Your tool layer: {mixConfig.toolLayer}

{if mixConfig.toolLayer == "google_adk":}
  Tools will be plain Python functions with docstrings (ADK style).
  See ADK section above.

{if mixConfig.toolLayer == "langchain":}
  Tools will use @tool decorator with optional args_schema.
  See LangChain section above.

{if mixConfig.toolLayer == "raw_rest":}
  Tools will use the built-in @tool decorator (AOB native).
  See Raw REST section below.

Bridge tip: You can convert tools between frameworks:
  • ADK → LangChain: StructuredTool.from_function(my_adk_func)
  • LangChain → ADK: Remove @tool, add Google-style docstring
    with Args: block, change return to dict with "status" key
  • Both frameworks share Pydantic models — define once, use
    as ADK output_schema AND LangChain args_schema.

  [C] Got it
  [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

#### If Raw REST Framework

```
Since you chose Raw REST, your tools use the built-in @tool decorator
pattern (already shown above). No framework wrapping needed.

  [C] Got it
  [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentStep: 3
  decisions:
    tools:
      builtin: ["{tool1}", "{tool2}"]
      custom: ["{tool3}"]
      config:
        http:
          baseUrl: "{url}"
          authMethod: "{api_key | oauth2 | basic | jwt | none}"
          timeoutSeconds: 30
          retryOnFailure: true
        bigquery:
          project: "{gcp_project}"
          dataset: "{dataset}"
          maxBytesScanned: "10GB"
          queryTimeoutSeconds: 60
          dryRun: true
        custom:
          - name: "{tool_name}"
            description: "{description}"
            input: "{input_type}"
            output: "{output_type}"
            dependencies: ["{lib1}"]
            needsCredentials: false
    toolQuality:
      reviewed: true
      improvedDescriptions: ["{tool_names_improved}"]
    toolPriority:
      - tool: "{tool_a}"
        priority: 1
        useWhen: "{condition}"
      - tool: "{tool_b}"
        priority: 2
        useWhen: "{condition}"
    knowledgeDiscovery: "{done | manual | skipped}"
    dataFlow:
      input: "{description}"
      processing: ["{step1}", "{step2}", "{step3}"]
      output: "{description}"
```

---

## ➡️ Next Step

> 🛑 **STOP and WAIT.** Ask the user to confirm their tool selections:
> `"Here are the tools we've selected: {tool list}. Look good?
> [C] Yes, let's configure enterprise features  [E] Change tools"`  [P] Pause

Only after the user explicitly confirms with **[C]**:

1. Update `project.yaml` → `step: 3`
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
2. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/03-architecture/step-03-enterprise.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise enterprise features.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
