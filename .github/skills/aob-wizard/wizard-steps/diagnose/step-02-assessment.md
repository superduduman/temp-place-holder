# Diagnose -- Step 2: Enterprise Readiness Assessment

> **Purpose:** Evaluate the scanned AI agent project across 15 enterprise
> readiness categories. Each criterion cites its authoritative source so
> users understand WHY it matters and WHERE the standard comes from.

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
> `READING: step-02-assessment.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Use ONLY information gathered in Step 1 (repo scan) -- do not hallucinate file contents
> 2. Score each category 0-10 using the rubric provided -- justify every score
> 3. Present categories in groups and pace the conversation
> 4. Cite the source for every finding where applicable
> 5. Start your response with: `Phase D -- Diagnose > Step 2: Assessment`
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - Dumping all 15 categories in a single response
> - Giving a score without evidence from the actual codebase
> - Inflating scores to be nice -- this is an honest assessment
> - Deflating scores to upsell -- score fairly based on evidence
> - Inventing findings not supported by the code you scanned
> - Presenting your own version of assessment criteria instead of this file's content
> - Summarizing or skipping entries in a MUST PRESENT block

---

## Scoring Rubric

All categories use the same 0-10 scale:

| Score | Grade | Meaning |
|---|---|---|
| 0-1 | F | Not addressed at all |
| 2-3 | D | Minimal / ad-hoc attempts |
| 4-5 | C | Partial implementation, significant gaps |
| 6-7 | B | Solid foundation, some enterprise gaps |
| 8-9 | A | Enterprise-grade, minor improvements possible |
| 10 | A+ | Best-in-class, exceeds enterprise standards |

**Scoring rule:** To earn a score of N, at least N of the checklist items
in that category should be present or substantially addressed. Partial
credit is acceptable -- a half-implemented feature counts as 0.5.

---

## Assessment Categories

Present each category to the user as a scored finding. For each:
1. State the category name and what it covers
2. List what you found (present) and what is missing (absent)
3. Cite the source/standard for each criterion
4. Give the score with brief justification
5. WAIT before proceeding to the next group

---

### Category 1: Architecture & Design Patterns

Evaluates structural quality, separation of concerns, and adherence to
recognized agent design patterns.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 1.1 | Recognized workflow pattern | Agent follows an identifiable pattern (ReAct, routing, pipeline, reflection, etc.) rather than ad-hoc control flow | _Google Cloud -- [Design Patterns for Agentic AI](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 1.2 | Config separated from code | Runtime configuration in YAML/JSON/env vars, not hardcoded in Python | _[Twelve-Factor App -- Config](https://12factor.net/config)_ |
| 1.3 | Single responsibility per module | Each file/class handles one concern (agent logic, tools, config, workflow) | _Martin Fowler -- Single Responsibility Principle_ |
| 1.4 | Dependency injection / provider pattern | LLM provider, tools, and services injected rather than instantiated inline | _Google Cloud -- [Agentic AI Architecture Components](https://cloud.google.com/architecture/choose-agentic-ai-architecture-components)_ |
| 1.5 | Clear entry point and execution flow | Traceable path from input to output without hidden side effects | _Google ADK -- [Quickstart](https://google.github.io/adk-docs/get-started/quickstart/)_ |
| 1.6 | State management strategy | Explicit state passing (Pydantic models, TypedDict, dataclass) rather than mutable globals | _LangGraph -- [State Management](https://langchain-ai.github.io/langgraph/)_ |
| 1.7 | Idempotent operations | Retryable operations produce the same result on repeated execution | _SRE Practices -- Google SRE Book_ |
| 1.8 | Modular tool registration | Tools registered via decorator or registry, not hardcoded in agent constructor | _Google ADK -- [Function Tools](https://google.github.io/adk-docs/tools-custom/function-tools/)_ |
| 1.9 | Agent-workflow separation | Agent reasoning logic separate from workflow orchestration | _[promptingguide.ai -- AI Workflows vs AI Agents](https://www.promptingguide.ai/agents/ai-workflows-vs-ai-agents)_ |
| 1.10 | Framework abstraction | LLM provider interactions wrapped in an abstraction layer enabling provider swaps | _Google Cloud -- [Architecture Components](https://cloud.google.com/architecture/choose-agentic-ai-architecture-components)_ |

---

### Category 2: Prompt Engineering Quality

Evaluates the quality, structure, and maintainability of system prompts
and prompt templates used by the agent.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 2.1 | Structured prompt format | System prompt contains distinct sections: role, context, instructions, constraints, output format | _[promptingguide.ai -- Prompt Elements](https://www.promptingguide.ai/introduction/elements)_ |
| 2.2 | Explicit output format specification | Prompt specifies expected response structure (JSON schema, markdown sections, labeled fields) | _[promptingguide.ai -- Introduction Tips](https://www.promptingguide.ai/introduction/tips)_ |
| 2.3 | Few-shot examples included | Prompt contains 2+ input/output examples demonstrating expected behavior | _[promptingguide.ai -- Few-Shot](https://www.promptingguide.ai/techniques/fewshot)_ |
| 2.4 | Negative examples / boundary conditions | Prompt shows what NOT to do, edge cases, or refusal examples | _[promptingguide.ai -- Adversarial Prompts](https://www.promptingguide.ai/prompts/adversarial)_ |
| 2.5 | Prompt externalization | Prompts stored in external files (`.txt`, `.md`, YAML), not hardcoded in Python | _[promptingguide.ai -- Context Engineering](https://www.promptingguide.ai/agents/context-engineering)_ |
| 2.6 | Prompt versioning / governance | Prompt changes tracked with version IDs, hashes, or Git history | _[promptingguide.ai -- Trustworthiness](https://www.promptingguide.ai/research/trustworthiness-in-llms)_ |
| 2.7 | Chain-of-thought / reasoning guidance | Prompts include instructions for step-by-step reasoning where applicable | _[promptingguide.ai -- Chain of Thought](https://www.promptingguide.ai/techniques/cot)_ |
| 2.8 | Context window management | Evidence of token budget awareness -- context trimming, summarization, or priority ordering | _[promptingguide.ai -- Context Engineering Deep Dive](https://www.promptingguide.ai/agents/context-engineering-deep-dive)_ |
| 2.9 | Safety constraints in prompt | System prompt includes explicit behavioral boundaries (what the agent must not do) | _Google ADK -- [Safety](https://google.github.io/adk-docs/safety/)_ |
| 2.10 | Prompt-task alignment | Prompt instructions match the actual task the agent performs (no copy-paste from generic templates) | _[promptingguide.ai -- Meta-Prompting](https://www.promptingguide.ai/techniques/meta-prompting)_ |

---

### Category 3: Error Handling & Resilience

Evaluates how the agent handles failures, retries, and degraded conditions.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 3.1 | All external calls wrapped | LLM calls, API calls, file I/O wrapped in try/except with specific exception types | _[Tenacity -- Retry Library](https://tenacity.readthedocs.io/)_ |
| 3.2 | Error classification | Errors categorized as transient (retry) vs permanent (fail) vs rate-limit (backoff) | _Google Cloud -- [Design Patterns for Agentic AI](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 3.3 | Retry with exponential backoff | Transient failures retried with backoff and jitter, not immediate retry loops | _[Tenacity](https://tenacity.readthedocs.io/); Google SRE -- Exponential Backoff_ |
| 3.4 | Graceful degradation | Fallback behavior when primary path fails (cheaper model, cached response, partial result) | _Google Cloud -- [Architecture Components](https://cloud.google.com/architecture/choose-agentic-ai-architecture-components)_ |
| 3.5 | Error context preserved | Exception handlers log the full context (input, traceback, relevant state) rather than swallowing | _Python -- Best Practices for Exception Handling_ |
| 3.6 | User-facing error safety | Error messages shown to users do not expose stack traces, internal paths, or secrets | _[OWASP -- Error Handling](https://owasp.org/www-project-web-security-testing-guide/)_ |
| 3.7 | Escalation chain | Multi-level escalation: retry -> model upgrade -> human review -> fail with report | _Google Cloud -- [Design Patterns](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 3.8 | Timeout configuration | All external calls have explicit timeouts, not relying on library defaults | _SRE Practices -- Cascading Failure Prevention_ |
| 3.9 | Circuit breaker pattern | Repeated failures trip a circuit breaker to prevent cascade | _Michael Nygard -- Release It!_ |
| 3.10 | Dead letter / failure queue | Failed requests captured for later inspection or replay, not silently dropped | _Enterprise Integration Patterns_ |

---

### Category 4: Security

Evaluates protection against common AI-specific and general application
security threats.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 4.1 | No hardcoded secrets | API keys, tokens, passwords in env vars or secret manager, never in source | _[OWASP Top 10 -- A07:2021](https://owasp.org/Top10/A07_2021-Identification_and_Authentication_Failures/)_ |
| 4.2 | Prompt injection defense | Input sanitization, delimiter-based isolation, or instruction hierarchy to resist injection | _[promptingguide.ai -- Adversarial Risks](https://www.promptingguide.ai/risks/adversarial); Google ADK -- [Safety](https://google.github.io/adk-docs/safety/)_ |
| 4.3 | PII detection and handling | Personal data identified and redacted/masked before logging or storage | _GDPR Art. 25 -- Data Protection by Design; [OWASP Top 10](https://owasp.org/Top10/)_ |
| 4.4 | Input validation | User inputs validated for length, format, content type before processing | _[promptingguide.ai -- Adversarial Prompts](https://www.promptingguide.ai/prompts/adversarial)_ |
| 4.5 | Output sanitization | Model outputs validated/sanitized before display, storage, or downstream use | _[promptingguide.ai -- Trustworthiness](https://www.promptingguide.ai/research/trustworthiness-in-llms)_ |
| 4.6 | Rate limiting | Request throttling to prevent abuse and cost explosion | _SRE Practices; [OWASP -- Rate Limiting](https://owasp.org/www-project-web-security-testing-guide/)_ |
| 4.7 | Tool argument validation | Tool inputs validated/sanitized before execution (no arbitrary file paths, SQL injection, etc.) | _Google ADK -- [Function Tools](https://google.github.io/adk-docs/tools-custom/function-tools/)_ |
| 4.8 | Dependency vulnerability management | Dependencies pinned and scanned for known CVEs | _[OWASP -- A06:2021 Vulnerable Components](https://owasp.org/Top10/A06_2021-Vulnerable_and_Outdated_Components/)_ |
| 4.9 | Secrets rotation support | Architecture supports key rotation without downtime | _SOC 2 -- Access Management Controls_ |
| 4.10 | Least privilege access | Agent only has permissions necessary for its task, no blanket admin access | _NIST -- Principle of Least Privilege_ |

---

### Category 5: Observability & Operations

Evaluates logging, tracing, monitoring, and operational readiness.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 5.1 | Structured logging | JSON or key-value structured log output, not unformatted print statements | _[structlog](https://www.structlog.org/); SRE Practices_ |
| 5.2 | Correlation IDs | Request-scoped IDs propagated across all log entries and external calls | _Distributed Systems Observability -- Cindy Sridharan_ |
| 5.3 | Execution tracing | Each agent step (LLM call, tool call, decision) recorded as a traceable span | _Google Cloud -- [Observability](https://cloud.google.com/architecture/multiagent-ai-system)_ |
| 5.4 | Log level discipline | Appropriate use of DEBUG/INFO/WARNING/ERROR/CRITICAL -- not everything at INFO | _Python Logging Best Practices_ |
| 5.5 | Alerting rules defined | Error rate, latency, cost, or consecutive-failure thresholds trigger alerts | _Google SRE -- Alerting on SLOs_ |
| 5.6 | Health check endpoint | Programmatic dependency health verification (LLM reachable, DB connected, disk OK) | _Kubernetes -- [Liveness/Readiness Probes](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)_ |
| 5.7 | Dashboard / metrics export | Key metrics (success rate, latency p50/p95/p99, cost, error breakdown) accessible | _Google Cloud -- [Monitoring](https://cloud.google.com/monitoring)_ |
| 5.8 | Operational runbook | Written procedures for startup, shutdown, debugging, incident response, rollback | _Google SRE -- Runbook Best Practices_ |
| 5.9 | Log retention and rotation | Logs rotated (daily/size-based) with a defined retention period | _SOC 2 -- Monitoring Controls; HIPAA -- 6-year retention_ |
| 5.10 | No sensitive data in logs | PII, secrets, full prompt contents, and raw model outputs excluded from log output | _GDPR Art. 25; [OWASP Top 10](https://owasp.org/Top10/)_ |

---

### Category 6: Cost Management & Efficiency

Evaluates token usage awareness, budget controls, and model selection
efficiency for LLM-powered systems.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 6.1 | Token usage tracking | Each LLM call records input/output token counts | _Google Cloud -- [Architecture Components](https://cloud.google.com/architecture/choose-agentic-ai-architecture-components)_ |
| 6.2 | Cost-per-request calculation | Dollar cost computed per request using model pricing tables | _Vertex AI -- [Pricing](https://cloud.google.com/vertex-ai/generative-ai/pricing)_ |
| 6.3 | Budget limits configured | Hard or soft spending limits that trigger alerts or block requests | _Enterprise cost governance best practice_ |
| 6.4 | Model tier strategy | Cheaper models for simple tasks, expensive models for complex tasks (routing by complexity) | _Google Cloud -- [Design Patterns](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 6.5 | Context window optimization | Unnecessary context stripped before sending to LLM (not stuffing full conversation history) | _[promptingguide.ai -- Context Engineering](https://www.promptingguide.ai/agents/context-engineering)_ |
| 6.6 | Caching for repeated queries | Identical or similar queries served from cache rather than re-calling the LLM | _SRE Practices -- Caching Strategies_ |
| 6.7 | Cost allocation / multi-tenant | Costs attributed to specific users, teams, or tenants for chargeback | _Enterprise SaaS cost management_ |
| 6.8 | Batch processing support | Multiple items processed in batches where possible rather than one-at-a-time LLM calls | _Efficiency best practice for high-volume systems_ |
| 6.9 | Cost alerts and reporting | Automated notifications when spending thresholds are approached or exceeded | _Google Cloud -- [Budget Alerts](https://cloud.google.com/billing/docs/how-to/budgets)_ |
| 6.10 | Model pricing table current | Pricing data reflects current model rates, not hardcoded stale values | _LLM provider pricing documentation_ |

---

### Category 7: Data Quality & Validation

Evaluates input/output schema enforcement, data handling, and type safety.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 7.1 | Input schemas defined | Pydantic, TypedDict, or JSON Schema for all inputs | _[Pydantic](https://docs.pydantic.dev/)_ |
| 7.2 | Output schemas defined | Structured output validation, not raw string parsing | _[Pydantic](https://docs.pydantic.dev/); [promptingguide.ai -- Elements](https://www.promptingguide.ai/introduction/elements)_ |
| 7.3 | Type enforcement | Strong typing throughout (not stringly-typed data flow) | _Python typing module; Pydantic_ |
| 7.4 | Null/missing handling | Explicit handling of None, empty strings, missing fields | _Defensive programming best practices_ |
| 7.5 | Data classification | Data tagged by sensitivity level (public, internal, confidential, restricted) | _ISO 27001 -- Information Classification_ |
| 7.6 | Schema versioning | API contracts versioned to prevent breaking changes | _API versioning best practices_ |
| 7.7 | Output determinism controls | Temperature, seed, top-p configured for reproducibility where needed | _[promptingguide.ai -- Introduction Settings](https://www.promptingguide.ai/introduction/settings)_ |
| 7.8 | Grounding / source attribution | Agent outputs cite their sources or data provenance | _[promptingguide.ai -- Knowledge Generation](https://www.promptingguide.ai/techniques/knowledge)_ |
| 7.9 | Hallucination mitigation | Strategies to detect or reduce fabricated information (RAG, verification, fact-checking) | _[promptingguide.ai -- Trustworthiness](https://www.promptingguide.ai/research/trustworthiness-in-llms)_ |
| 7.10 | Data pipeline validation | Intermediate data between workflow steps validated, not passed blindly | _Enterprise data pipeline best practices_ |

---

### Category 8: Testing & Quality Assurance

Evaluates test coverage, test types, and quality assurance practices.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 8.1 | Unit tests for core logic | pytest or unittest covering agent logic, tools, utilities | _[pytest](https://docs.pytest.org/)_ |
| 8.2 | LLM call mocking | Tests run without real API calls using mock/stub LLM responses | _Testing best practices for LLM systems_ |
| 8.3 | Edge case coverage | Tests for empty input, maximum-length input, malformed input, unicode, special characters | _Google ADK -- [Evaluate / Criteria](https://google.github.io/adk-docs/evaluate/criteria/)_ |
| 8.4 | Security tests | Prompt injection, PII leak, dangerous tool argument test cases | _[promptingguide.ai -- Adversarial](https://www.promptingguide.ai/prompts/adversarial)_ |
| 8.5 | Data-driven test suite | CSV or parameterized test cases enabling non-developers to add test scenarios | _Data-driven testing methodology_ |
| 8.6 | Regression detection | Execution snapshot comparison or output diffing to catch regressions | _Software testing -- regression testing_ |
| 8.7 | CI pipeline configured | Tests run automatically on push/PR via GitHub Actions, Cloud Build, or similar | _DevOps -- CI/CD best practices_ |
| 8.8 | Integration tests | Tests that exercise the full agent pipeline (input -> process -> output) with mocked externals | _Testing pyramid -- integration layer_ |
| 8.9 | Performance benchmarks | Latency and token usage recorded per test run for trend tracking | _Performance testing best practices_ |
| 8.10 | Test documentation | README or docs explain how to run tests, what they cover, and how to add new ones | _Developer documentation best practices_ |

---

### Category 9: Compliance & Governance

Evaluates regulatory compliance readiness and governance controls.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 9.1 | Compliance framework identified | Clear statement of which regulations apply (HIPAA, SOC 2, GDPR, FedRAMP, or none) | _[NIST Cybersecurity Framework](https://www.nist.gov/cyberframework)_ |
| 9.2 | Audit trail for decisions | Every LLM call, tool invocation, and human approval logged immutably | _SOC 2 -- Monitoring Controls; HIPAA -- Audit Controls_ |
| 9.3 | Data retention policy | Defined retention periods for logs, traces, user data with automated cleanup | _HIPAA -- 6-year retention; GDPR Art. 5(1)(e) -- Storage Limitation_ |
| 9.4 | Access control model | Authentication and authorization for agent endpoints and admin functions | _SOC 2 -- Logical Access Controls_ |
| 9.5 | Consent handling | User consent captured before processing personal data (if applicable) | _GDPR Art. 6 -- Lawfulness of Processing_ |
| 9.6 | Right to deletion | Mechanism to purge specific user data on request | _GDPR Art. 17 -- Right to Erasure_ |
| 9.7 | Breach notification readiness | Incident response plan with defined notification timelines | _GDPR Art. 33 -- 72-hour breach notification; HIPAA Breach Notification Rule_ |
| 9.8 | Data processing agreements | Third-party LLM providers covered under appropriate agreements (BAA, DPA) | _HIPAA -- Business Associate Agreements_ |
| 9.9 | Human-in-the-loop for high-risk decisions | Approval gates for consequential agent actions (financial, medical, legal) | _Google Cloud -- [Human-in-the-Loop Pattern](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 9.10 | Model governance | Model selection, versioning, and update processes documented and controlled | _[promptingguide.ai -- Trustworthiness](https://www.promptingguide.ai/research/trustworthiness-in-llms)_ |

---

### Category 10: Scalability & Performance

Evaluates the system's ability to handle production load and growth.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 10.1 | Concurrent request handling | Async or threaded processing, not single-threaded blocking | _Python asyncio; SRE Practices_ |
| 10.2 | Rate limiting configured | Request throttling per user/tenant/IP to prevent abuse and resource exhaustion | _[OWASP -- Rate Limiting](https://owasp.org/www-project-web-security-testing-guide/)_ |
| 10.3 | Queue / backpressure | Async operations use queues with backpressure to prevent overload | _Enterprise Integration Patterns -- Backpressure_ |
| 10.4 | Resource cleanup | Connections, file handles, and temp files properly closed/released | _Python context managers; SRE Practices_ |
| 10.5 | Cache strategy | Frequently accessed data (embeddings, common queries, config) cached | _SRE Practices -- Caching Strategies_ |
| 10.6 | Horizontal scaling path | Architecture supports multiple instances behind a load balancer | _Kubernetes -- Horizontal Pod Autoscaler_ |
| 10.7 | Latency measurement | Response time measured and logged per request (p50, p95, p99 tracked) | _Google SRE -- Latency SLOs_ |
| 10.8 | Connection pooling | Database and HTTP connections pooled, not created per-request | _Database best practices; httpx/aiohttp connection pools_ |
| 10.9 | Graceful shutdown | In-flight requests completed before process termination (SIGTERM handling) | _Kubernetes -- [Graceful Shutdown](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/)_ |
| 10.10 | Load testing evidence | Results from load testing (Locust, k6, or similar) or documented capacity limits | _[Locust](https://locust.io/); [k6](https://k6.io/)_ |

---

### Category 11: Repeatability & Determinism

Evaluates whether agent behavior is reproducible and predictable across runs.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 11.1 | Deterministic configuration | Temperature, seed, top_p explicitly set rather than relying on provider defaults | _[promptingguide.ai -- Settings](https://www.promptingguide.ai/introduction/settings)_ |
| 11.2 | Reproducible environment | Dependencies pinned to exact versions (not ranges) in lockfile | _[Twelve-Factor App -- Dependencies](https://12factor.net/dependencies)_ |
| 11.3 | Seeded randomness | Any non-LLM randomness (shuffling, sampling) uses configurable seeds | _Scientific computing reproducibility_ |
| 11.4 | Snapshot comparison capability | Ability to capture and diff execution traces across runs | _Regression testing methodology_ |
| 11.5 | Idempotent re-execution | Running the same input twice produces functionally equivalent output | _SRE -- Idempotency_ |
| 11.6 | Environment parity | Dev, staging, and production environments configured identically (Docker/IaC) | _[Twelve-Factor App -- Dev/Prod Parity](https://12factor.net/dev-prod-parity)_ |
| 11.7 | Configuration as code | All runtime configuration checked into version control, not manual console edits | _Infrastructure as Code best practices_ |
| 11.8 | Build reproducibility | Same commit always produces the same artifact (Dockerfile with pinned base, deterministic install) | _Docker -- Reproducible Builds_ |
| 11.9 | Test stability | Tests pass consistently (no flaky tests dependent on timing, network, or randomness) | _Testing best practices -- Flaky test elimination_ |
| 11.10 | Prompt stability tracking | Changes to prompts tracked and correlated with output quality changes | _[promptingguide.ai -- Trustworthiness](https://www.promptingguide.ai/research/trustworthiness-in-llms)_ |

---

### Category 12: Agent Workflow & Orchestration

Evaluates the quality of the agent's workflow design, tool integration, and
multi-step orchestration.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 12.1 | Workflow pattern clarity | Workflow follows a recognizable, documented pattern (not tangled control flow) | _Google Cloud -- [Design Patterns for Agentic AI](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 12.2 | Step boundaries defined | Each workflow step has clear input, output, and transition conditions | _Google ADK -- [Workflow Agents](https://google.github.io/adk-docs/agents/workflow-agents/)_ |
| 12.3 | Tool calling discipline | Tools called with validated arguments and results checked before use | _[promptingguide.ai -- Function Calling](https://www.promptingguide.ai/agents/function-calling); Google ADK -- [Function Tools](https://google.github.io/adk-docs/tools-custom/function-tools/)_ |
| 12.4 | Workflow state visibility | Current workflow state inspectable for debugging (not opaque) | _LangGraph -- StateGraph design_ |
| 12.5 | Conditional routing | Workflow branches based on content/classification, not just sequential execution | _Google Cloud -- [Routing Pattern](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 12.6 | Loop termination guarantees | Iterative workflows have maximum iteration limits to prevent infinite loops | _Google ADK -- [Agent Loop Pattern](https://google.github.io/adk-docs/agents/workflow-agents/)_ |
| 12.7 | Multi-agent communication | If multi-agent: agents communicate via defined protocols, not implicit shared state | _Google -- [A2A Protocol](https://github.com/google/A2A); Google ADK -- [Multi-Agents](https://google.github.io/adk-docs/agents/multi-agents/)_ |
| 12.8 | Workflow versioning | Workflow definitions versioned for rollback and audit | _Enterprise workflow management_ |
| 12.9 | Human-in-the-loop integration points | Workflow supports pause/resume for human approval at critical decision points | _Google Cloud -- [Human-in-the-Loop Pattern](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 12.10 | Workflow visualization | Workflow graph can be rendered or described for stakeholder review | _LangGraph -- graph visualization; Google ADK Dev UI_ |

---

### Category 13: Latency & Response Quality

Evaluates the agent's responsiveness and output quality characteristics.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 13.1 | Response latency measurement | End-to-end latency captured per request with breakdown by step (LLM, tool, processing) | _Google SRE -- Latency SLOs_ |
| 13.2 | Streaming support | Long-running responses streamed to the user rather than blocking until complete | _Google ADK -- Streaming Agent tutorial_ |
| 13.3 | LLM call minimization | Unnecessary LLM round-trips eliminated (caching, prompt consolidation, batching) | _Cost and latency optimization best practice_ |
| 13.4 | Parallel execution where safe | Independent tool calls or sub-tasks executed in parallel, not sequentially | _Google Cloud -- [Parallel Multi-Agent Pattern](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system)_ |
| 13.5 | Timeout per step | Each workflow step has an individual timeout, not just a global request timeout | _SRE -- Cascading Failure Prevention_ |
| 13.6 | SLO definition | Target latency SLO defined (e.g., p95 < 5s) with measurement | _Google SRE -- Service Level Objectives_ |
| 13.7 | Cold start optimization | First-request latency minimized (connection pre-warming, lazy initialization) | _Cloud Run -- Cold Start Optimization_ |
| 13.8 | Output quality evaluation | Agent outputs evaluated against correctness/completeness criteria (not just "it ran") | _Google ADK -- [Evaluate / Criteria](https://google.github.io/adk-docs/evaluate/criteria/)_ |
| 13.9 | Confidence scoring | Agent reports confidence level with its responses, enabling downstream decision-making | _[promptingguide.ai -- Trustworthiness](https://www.promptingguide.ai/research/trustworthiness-in-llms)_ |
| 13.10 | Degraded mode latency | Fallback paths maintain acceptable latency (not exponential degradation on failure) | _SRE -- Graceful Degradation_ |

---

### Category 14: Documentation & Knowledge

Evaluates documentation completeness for development, operations, and onboarding.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 14.1 | README with quickstart | README explains what the agent does, how to set up, and how to run in under 5 minutes | _Open source best practices_ |
| 14.2 | Architecture overview | Document or diagram showing components, data flow, and external dependencies | _Architecture Decision Records; C4 Model_ |
| 14.3 | API reference | Public interfaces documented with parameters, return types, and examples | _Developer documentation best practices_ |
| 14.4 | Operational runbook | Step-by-step procedures for deployment, monitoring, troubleshooting, and rollback | _Google SRE -- Runbook Best Practices_ |
| 14.5 | Configuration reference | All environment variables, settings, and feature flags documented with defaults | _[Twelve-Factor App -- Config](https://12factor.net/config)_ |
| 14.6 | Deployment guide | Instructions for each deployment target (local, Docker, cloud, CI/CD) | _DevOps documentation best practices_ |
| 14.7 | Inline code comments | Complex logic explained at the point of implementation, not just in external docs | _Code readability best practices_ |
| 14.8 | Architecture Decision Records | Key decisions documented with context, decision, alternatives, and consequences | _Michael Nygard -- Architecture Decision Records_ |
| 14.9 | Changelog | Changes tracked between versions following a consistent format | _[Keep a Changelog](https://keepachangelog.com/)_ |
| 14.10 | Onboarding documentation | New developer can understand and contribute within 1 day using available docs | _Developer experience best practices_ |

---

### Category 15: Deployment & Infrastructure

Evaluates production deployment readiness and infrastructure maturity.

| # | Criterion | What to Look For | Source |
|---|---|---|---|
| 15.1 | Containerized | Application packaged in Docker with a well-structured Dockerfile | _Docker -- [Best Practices](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)_ |
| 15.2 | Infrastructure as Code | Deployment defined in manifests (K8s YAML, Terraform, CloudFormation), not manual steps | _IaC best practices_ |
| 15.3 | CI/CD pipeline | Automated lint, test, build, deploy pipeline on every push | _DevOps -- CI/CD best practices_ |
| 15.4 | Environment separation | Distinct dev, staging, production environments with appropriate configs | _[Twelve-Factor App -- Dev/Prod Parity](https://12factor.net/dev-prod-parity)_ |
| 15.5 | Health probes configured | Liveness and readiness probes defined for container orchestrators | _Kubernetes -- [Configure Probes](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)_ |
| 15.6 | Resource limits set | CPU and memory limits defined to prevent resource exhaustion | _Kubernetes -- Resource Management_ |
| 15.7 | Rollback strategy | Ability to revert to a previous version quickly | _DevOps -- Deployment strategies_ |
| 15.8 | Secrets management | Secrets injected via secret manager (GCP Secret Manager, Vault, K8s Secrets), not env files in images | _[OWASP -- Secret Management](https://owasp.org/www-project-web-security-testing-guide/)_ |
| 15.9 | TLS / HTTPS | All network communication encrypted in transit | _SOC 2 -- Encryption Controls; OWASP_ |
| 15.10 | Multi-region readiness | Architecture supports or can easily be extended to multi-region deployment | _Cloud architecture -- High Availability_ |

---

## Presentation Instructions

Present categories in groups of 3, then pause for user response:

**Group 1 (Core):** Categories 1-3 (Architecture, Prompt Engineering, Error Handling)
**Group 2 (Security & Ops):** Categories 4-6 (Security, Observability, Cost)
**Group 3 (Quality):** Categories 7-9 (Data Quality, Testing, Compliance)
**Group 4 (Performance):** Categories 10-12 (Scalability, Repeatability, Workflow)
**Group 5 (Readiness):** Categories 13-15 (Latency, Documentation, Deployment)

After each group:

```
GROUP {N} ASSESSMENT COMPLETE ({category names})
---------------------------------------------------------------------------
{Category A}:   {score}/10 ({grade})  {1-line justification}
{Category B}:   {score}/10 ({grade})  {1-line justification}
{Category C}:   {score}/10 ({grade})  {1-line justification}

Shall I continue to the next group, or discuss these findings first?

[C] Continue to next group
[D] Discuss -- I have questions about these scores
[J] Jump to a specific category for details

--- Always Available -------------------------------------------------
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause and save progress

Or just describe what you need -- I will adapt.
----------------------------------------------------------------------
```

> STOP and WAIT after each group.

---

>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
> 📂 **NEXT STEP — MANDATORY:**
> LOAD `.github/skills/aob-wizard/wizard-steps/diagnose/step-03-scorecard.md`, READ its entire contents, then EXECUTE it.
> Do NOT proceed from memory. Do NOT improvise the scorecard.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
