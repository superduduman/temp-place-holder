# Sources & References

> Enterprise-grade research, frameworks, and methodologies that informed the design and implementation of the Agent Orchestration Builder.

---

## Table of Contents

- [GitHub Repositories](#github-repositories)
- [Google Cloud Architecture Documentation](#google-cloud-architecture-documentation)
- [Google ADK Documentation](#google-adk-documentation)
- [Prompting Guide (promptingguide.ai)](#prompting-guide-promptingguideai)
- [Agent Pattern Libraries](#agent-pattern-libraries)
- [Core Frameworks & Libraries](#core-frameworks--libraries)
- [AI / LLM Techniques](#ai--llm-techniques)
- [Creative & Ideation Methodologies](#creative--ideation-methodologies)
- [Pressure Testing & Review Techniques](#pressure-testing--review-techniques)
- [Protocols & Interoperability Standards](#protocols--interoperability-standards)
- [Security & Compliance Standards](#security--compliance-standards)
- [Testing & Resilience Tools](#testing--resilience-tools)
- [Cloud Platform Services](#cloud-platform-services)
- [Development Tools & Conventions](#development-tools--conventions)

---

## GitHub Repositories

### Google & GCP Repositories

| Repository | Description |
|---|---|
| [google/adk-python](https://github.com/google/adk-python) | Google's Agent Development Kit for Python — the canonical reference for ADK agent construction patterns including `Agent()` constructors, `root_agent` conventions, `adk web`/`adk run` CLI, and the dev UI. Foundation for the ADK framework target. |
| [google/A2A](https://github.com/google/A2A) | Google's Agent-to-Agent protocol specification — defines Agent Cards (JSON), inter-agent communication contracts, and discovery mechanisms for multi-agent systems. |
| [GoogleCloudPlatform/agent-starter-pack](https://github.com/GoogleCloudPlatform/agent-starter-pack) | Production-ready starter templates for building AI agents on Google Cloud — includes ADK + Cloud Run deployment configs, CI/CD pipelines, Vertex AI integration, and observability patterns. |
| [GoogleCloudPlatform/generative-ai](https://github.com/GoogleCloudPlatform/generative-ai) | Google Cloud's collection of Gemini notebooks, Vertex AI integration patterns, and generative AI sample code covering model hosting, fine-tuning, and production deployment. |
| [modelcontextprotocol/python-sdk](https://github.com/modelcontextprotocol/python-sdk) | The official Python SDK for the Model Context Protocol (MCP) — tool server implementation, stdio/SSE transports, and patterns for standardized tool integration across AI frameworks. |

### Community Agent Pattern Repositories

| Repository | Description |
|---|---|
| [nicholasgoudsward/awesome-google-adk](https://github.com/nicholasgoudsward/awesome-google-adk) | Curated list of Google ADK resources, tools, examples, and community projects — a comprehensive index for ADK ecosystem discovery and best practices. |
| [nicholasgoudsward/awesome-agentic-patterns](https://github.com/nicholasgoudsward/awesome-agentic-patterns) | Curated collection of agentic AI design patterns from across the industry — covers orchestration strategies, reasoning loops, tool use patterns, and multi-agent coordination approaches. |
| [aiagentsdirectory/Agentic-design-patterns](https://github.com/aiagentsdirectory/Agentic-design-patterns) | Comprehensive catalog of agentic AI design patterns with implementation guidance — includes reflection, tool use, planning, multi-agent collaboration, and workflow orchestration patterns. |
| [spec-to-agents](https://github.com/spec-to-agents) | Framework for converting specifications into agent architectures — informed the wizard's approach to translating user requirements into structured agent configurations. |
| [learnwithparam/ai-agents-pattern](https://github.com/learnwithparam/ai-agents-pattern) | 46 production-ready, provider-agnostic agent patterns — each with full implementation code, covering everything from basic ReAct loops to advanced multi-agent orchestrations. |
| [langchain-ai/langgraph](https://github.com/langchain-ai/langgraph) | LangChain's graph-based multi-agent orchestration framework — StateGraph workflows, node/edge definitions, conditional routing, and persistence patterns. Primary reference for the LangGraph framework target. |
| [anthropics/anthropic-cookbook](https://github.com/anthropics/anthropic-cookbook) | Anthropic's collection of prompt engineering patterns, tool use examples, structured output techniques, and best practices for building production AI systems. |

---

## Google Cloud Architecture Documentation

Enterprise reference architectures published by Google Cloud for designing agentic AI systems at scale.

| Document | Description |
|---|---|
| [Choosing Design Patterns for Agentic AI Systems](https://cloud.google.com/architecture/choose-design-pattern-agentic-ai-system) | Defines 11 canonical agent design patterns: Single-agent, Sequential Multi-agent, Parallel Multi-agent, Agent Loop, Review & Critique, Iterative Refinement, Coordinator, Hierarchical, Swarm, ReAct, and Human-in-the-Loop. Primary source for pattern classification in the wizard. |
| [Multi-agent AI System Architecture](https://cloud.google.com/architecture/multiagent-ai-system) | Full reference architecture for multi-agent systems: Frontend → Agent Orchestration → ADK → AI Model → Model Armor → MCP → A2A. Informed the system-level architecture recommendations. |
| [Choosing Agentic AI Architecture Components](https://cloud.google.com/architecture/choose-agentic-ai-architecture-components) | Component selection guide covering frameworks, tools (MCP, API management), memory systems, model selection, runtimes, and deployment targets for production agentic systems. |
| [Single-agent AI System with ADK and Cloud Run](https://cloud.google.com/architecture/single-agent-ai-system-adk-cloud-run) | Step-by-step reference for deploying a single ADK agent on Cloud Run — includes MCP Toolbox for Databases, observability instrumentation, and production hardening patterns. |
| [Vertex AI Documentation](https://cloud.google.com/vertex-ai/docs) | Google Cloud's unified AI platform documentation — Gemini API, model deployment, evaluation, and enterprise AI infrastructure. |

---

## Google ADK Documentation

Official documentation for Google's Agent Development Kit, cited as `_Source:_` annotations throughout the wizard steps.

| Page | Description |
|---|---|
| [Get Started / Quickstart](https://google.github.io/adk-docs/get-started/quickstart/) | ADK project structure, `root_agent = Agent(...)` pattern, development UI setup, and first-agent walkthrough. |
| [Tutorials](https://google.github.io/adk-docs/tutorials/) | Multi-tool agent, agent team coordination, streaming agent, and visual builder tutorials with complete implementation examples. |
| [Agents / LLM Agents](https://google.github.io/adk-docs/agents/llm-agents/) | LLM agent configuration — model selection, instruction formatting, output parsing, and the `LlmAgent` class API. |
| [Agents / Workflow Agents](https://google.github.io/adk-docs/agents/workflow-agents/) | Workflow agent types — `SequentialAgent`, `ParallelAgent`, and `LoopAgent` for deterministic orchestration without LLM overhead. |
| [Agents / Multi-agents](https://google.github.io/adk-docs/agents/multi-agents/) | Multi-agent coordination patterns — agent delegation via `sub_agents`, transfer protocols, shared state, and hierarchical agent teams. |
| [Tools / Custom Function Tools](https://google.github.io/adk-docs/tools-custom/function-tools/) | Building custom function tools for ADK agents — the `@tool` decorator, parameter schemas, return value conventions, and async tool patterns. |
| [Safety](https://google.github.io/adk-docs/safety/) | ADK safety and guardrail framework — before/after model callbacks, input/output validation, content filtering, and safety policy enforcement. |
| [Callbacks / Types of Callbacks](https://google.github.io/adk-docs/callbacks/types-of-callbacks/) | Callback patterns — `before_model_callback`, `after_model_callback`, `before_tool_callback`, `after_tool_callback` for intercepting and modifying agent behavior. |
| [Evaluate / Criteria](https://google.github.io/adk-docs/evaluate/criteria/) | Agent evaluation criteria — correctness, groundedness, safety, tool use accuracy, and custom evaluation metrics for measuring agent quality. |

---

## Prompting Guide (promptingguide.ai)

The [Prompting Guide](https://www.promptingguide.ai/) is one of the most comprehensive open-source resources for prompt engineering research, techniques, and best practices. The following pages were extensively studied and directly informed the wizard's prompt quality assessment, generation, and review systems.

### Introduction & Fundamentals

| Page | Description |
|---|---|
| [Introduction / Elements](https://www.promptingguide.ai/introduction/elements) | The four core elements of a prompt — Instruction, Context, Input Data, and Output Indicator. Foundation for the wizard's prompt structure validation and quality scoring. |
| [Introduction / Tips](https://www.promptingguide.ai/introduction/tips) | Practical prompt engineering tips — specificity, avoiding ambiguity, "do" vs "don't" framing, and iterative refinement strategies. Applied across prompt generation and review steps. |
| [Introduction / Settings](https://www.promptingguide.ai/introduction/settings) | LLM configuration parameters — temperature, top-p, max tokens, frequency penalty, and their effects on output quality. Informs the design step's model configuration guidance. |

### Techniques

| Page | Description |
|---|---|
| [Techniques Overview](https://www.promptingguide.ai/techniques) | Comprehensive catalog of prompting techniques — zero-shot, few-shot, chain-of-thought, self-consistency, and advanced strategies for maximizing LLM performance. |
| [Techniques / Chain-of-Thought (CoT)](https://www.promptingguide.ai/techniques/cot) | Step-by-step reasoning in prompts — enables complex problem decomposition and shows measurable accuracy improvements on reasoning tasks. Core technique referenced in agent instruction generation. |
| [Techniques / Few-Shot Prompting](https://www.promptingguide.ai/techniques/fewshot) | Example-driven prompt construction — providing demonstrations to guide model behavior, format compliance, and output consistency. Used in agent prompt template generation. |
| [Techniques / Prompt Chaining](https://www.promptingguide.ai/techniques/prompt_chaining) | Breaking complex tasks into sequential prompt stages — each stage's output feeds the next. Maps directly to the `prompt_chaining` workflow pattern in the wizard. |
| [Techniques / Knowledge Generation](https://www.promptingguide.ai/techniques/knowledge) | Generating relevant knowledge before answering — improves accuracy on knowledge-intensive tasks by pre-loading context. Informs the `knowledge` agent type design. |
| [Techniques / APE (Automatic Prompt Engineer)](https://www.promptingguide.ai/techniques/ape) | Automated prompt optimization — using LLMs to generate, score, and refine prompts at scale. Influenced the prompt quality assessment and auto-improvement capabilities. |
| [Techniques / ART (Automatic Reasoning and Tool-use)](https://www.promptingguide.ai/techniques/art) | Combining automated reasoning with tool selection — the model decides when and how to use tools within a reasoning chain. Informed the tool-calling workflow pattern design. |
| [Techniques / Meta-Prompting](https://www.promptingguide.ai/techniques/meta-prompting) | Using prompts to generate better prompts — meta-level prompt construction where the LLM acts as its own prompt engineer. Influenced the wizard's iterative prompt refinement approach. |

### Agents

| Page | Description |
|---|---|
| [Agents Overview](https://www.promptingguide.ai/agents) | Comprehensive guide to LLM-based agents — architecture, capabilities, tool use, planning, memory, and multi-agent systems. Foundational reference for the wizard's agent design framework. |
| [Agents / AI Workflows vs AI Agents](https://www.promptingguide.ai/agents/ai-workflows-vs-ai-agents) | Critical distinction between deterministic workflows and autonomous agents — when to use each, hybrid approaches, and decision criteria. Directly implemented in the wizard's decomposition step. |
| [Agents / Deep Agents](https://www.promptingguide.ai/agents/deep-agents) | Advanced deep agent architectures — recursive task decomposition, long-horizon planning, and autonomous research capabilities. Informed multi-agent orchestration patterns. |
| [Agents / Function Calling](https://www.promptingguide.ai/agents/function-calling) | LLM function calling patterns — schema definition, parameter extraction, error handling, and multi-tool orchestration. Referenced throughout tool architecture, code generation, and review steps. |
| [Agents / Context Engineering](https://www.promptingguide.ai/agents/context-engineering) | Designing and managing the information context provided to agents — what to include, when to trim, and how to structure context for optimal performance. |
| [Agents / Context Engineering Deep Dive](https://www.promptingguide.ai/agents/context-engineering-deep-dive) | Advanced context management — dynamic context windows, retrieval-augmented generation integration, context prioritization, and memory consolidation strategies. |

### Applications & Prompts

| Page | Description |
|---|---|
| [Applications Overview](https://www.promptingguide.ai/applications) | Real-world prompt engineering applications — code generation, data analysis, classification, summarization, and domain-specific use cases. Informed pattern selection guidance. |
| [Applications / Prompt Function](https://www.promptingguide.ai/applications/pf) | Treating prompts as reusable functions with defined inputs and outputs — composable prompt templates that can be chained, nested, and parameterized. |
| [Prompts / Adversarial Prompting](https://www.promptingguide.ai/prompts/adversarial) | Adversarial prompt techniques and defenses — prompt injection, jailbreaking, and leak attacks. Primary reference for the input validation and security hardening steps. |

### Guides

| Page | Description |
|---|---|
| [Guides / Context Engineering Guide](https://www.promptingguide.ai/guides/context-engineering-guide) | Practical guide to context engineering — structuring system prompts, managing conversation history, and optimizing context for production agent systems. |

### Research

| Page | Description |
|---|---|
| [Research Overview](https://www.promptingguide.ai/research) | Latest prompt engineering research — emerging techniques, benchmarks, and academic findings that push the state of the art. |
| [Research / Trustworthiness in LLMs](https://www.promptingguide.ai/research/trustworthiness-in-llms) | Research on LLM reliability, hallucination mitigation, calibration, and confidence estimation — informs the wizard's trustworthiness checks and output validation patterns. |
| [Research / LLM Agent Risks](https://www.promptingguide.ai/research/llm-agents-risks) | Systematic analysis of risks in LLM-based agents — tool misuse, cascading failures, unauthorized actions, and safety boundaries. Applied in the review and security audit steps. |
| [Research / Deep Research](https://www.promptingguide.ai/research/deep-research) | Research on deep research agents — autonomous investigation, multi-step information gathering, and synthesis capabilities. |
| [Research / Reasoning in LLMs](https://www.promptingguide.ai/research/reasoning-llms) | Research on reasoning capabilities — chain-of-thought emergence, self-consistency, and the limits of LLM reasoning for complex multi-step tasks. |

### Risks

| Page | Description |
|---|---|
| [Risks / Adversarial Attacks](https://www.promptingguide.ai/risks/adversarial) | Taxonomy of adversarial attacks on LLMs — prompt injection, data poisoning, model extraction, and defense strategies. Referenced in input validation and security architecture steps. |
| [Risks Overview](https://www.promptingguide.ai/risks) | Comprehensive risk landscape for LLM systems — bias, toxicity, hallucination, privacy leakage, and operational risks with mitigation strategies. |

### Optimization

| Page | Description |
|---|---|
| [Optimizing Prompts](https://www.promptingguide.ai/models/optimizing-prompts) | Model-specific prompt optimization strategies — tuning prompts for different LLM architectures, balancing cost vs quality, and systematic A/B testing approaches. |

---

## Agent Pattern Libraries

| Source | Description |
|---|---|
| [Agent Patterns Library](https://agent-patterns.readthedocs.io/) | 9 battle-tested, enterprise-grade agent patterns with full LangGraph implementations — includes supervisor, hierarchical, consensus, and debate patterns with production-ready prompt templates. |
| [Comprehensive Agent Patterns (46 patterns)](https://github.com/learnwithparam/ai-agents-pattern) | Provider-agnostic pattern catalog spanning basic (ReAct, tool-use), intermediate (multi-agent, RAG), and advanced (swarm, hierarchical planning) architectures. |

---

## Core Frameworks & Libraries

Production dependencies and integrations referenced throughout the codebase and wizard.

| Framework / Library | Description |
|---|---|
| [Google ADK](https://google.github.io/adk-docs/) (google-adk >= 0.2.0) | Google's Agent Development Kit — primary agent framework for GCP with native Vertex AI integration, agent lifecycle management, and built-in evaluation. |
| [LangChain](https://www.langchain.com/) | The most widely adopted LLM application framework — provides tool decorators, LLM wrappers, chain composition, and a rich ecosystem of integrations for building agent systems. |
| [LangGraph](https://langchain-ai.github.io/langgraph/) (>= 0.1.0) | Graph-based multi-agent orchestration built on LangChain — `StateGraph` for defining workflows as nodes and edges, with built-in persistence, streaming, and human-in-the-loop support. |
| [Pydantic](https://docs.pydantic.dev/) (>= 2.0) | Data validation and settings management using Python type annotations — provides the schema validation layer for agent configurations, state models, and API contracts. |
| [pydantic-settings](https://docs.pydantic.dev/latest/concepts/pydantic_settings/) (>= 2.0.0) | Environment-based configuration management — loads settings from `.env` files, environment variables, and secrets with full type validation. |
| [google-cloud-aiplatform](https://cloud.google.com/python/docs/reference/aiplatform/latest) (>= 1.0.0) | Google Cloud Vertex AI Python SDK — model hosting, prediction endpoints, evaluation, and ML operations for production AI workloads. |
| [Tenacity](https://tenacity.readthedocs.io/) (>= 8.0.0) | Advanced retry library for Python — `@retry` decorator with exponential backoff, jitter, custom stop/wait strategies, and callback hooks for resilient API calls. |
| [structlog](https://www.structlog.org/) (>= 23.1.0) | Structured logging for Python — produces machine-parseable log events with contextual key-value pairs for observability and debugging in production agent systems. |
| [PyYAML](https://pyyaml.org/) (>= 6.0) | YAML parsing and serialization — used for agent configuration files, project definitions, and the wizard's YAML schema system. |
| [pytest](https://docs.pytest.org/) (>= 7.0.0) | Python testing framework — fixtures, parametrization, and plugin architecture used as the testing backbone for generated agent projects. |
| [httpx](https://www.python-httpx.org/) (>= 0.25.0) | Modern async HTTP client for Python — used for testing async agent endpoints and external API integration testing. |

---

## AI / LLM Techniques

Established AI and prompt engineering techniques that informed the wizard's pattern library and recommendation engine.

| Technique | Description |
|---|---|
| **ReAct** (Reason + Act) | Interleaves reasoning traces with action execution — the agent thinks step-by-step, decides on a tool action, observes the result, and continues reasoning. One of the 8 core workflow patterns in the wizard. |
| **Chain of Thought (CoT)** | Prompting the model to show its reasoning step-by-step before producing a final answer — dramatically improves accuracy on complex reasoning, math, and logic tasks. |
| **Tree of Thoughts** | Extends chain-of-thought by exploring multiple reasoning paths as a tree, evaluating branches, and backtracking when needed — enables systematic exploration of solution spaces. |
| **Graph of Thoughts** | Represents reasoning as an interconnected graph rather than a linear chain or tree — supports cycles, merging of ideas, and systems-level thinking about complex problems. |
| **Self-Reflection / Meta-Cognition** | Agents evaluate their own outputs, assess confidence levels, and identify potential errors before returning results — improves reliability through built-in quality checks. |
| **Constitutional AI** | Developed by Anthropic — uses a set of principles (a "constitution") to guide AI behavior, reduce harmful outputs, and enforce policy compliance through self-critique and revision. |
| **Plan & Solve** | Two-phase approach: first decompose the problem into a step-by-step plan, then execute each step sequentially — reduces errors on complex multi-step tasks. |
| **Few-Shot Learning** | Providing examples in the prompt to demonstrate desired behavior, format, and reasoning style — one of the most reliable techniques for steering model outputs. |
| **Prompt Chaining** | Breaking a complex task into a sequence of simpler prompts where each stage's output becomes the next stage's input — enables reliable handling of multi-step workflows. |
| **Tool Calling / Function Calling** | Enabling LLMs to invoke external tools, APIs, and functions based on the conversation context — the foundation for agentic behavior and real-world task completion. |
| **RAG (Retrieval-Augmented Generation)** | Combining LLM generation with retrieved documents from a knowledge base — grounds responses in factual data and reduces hallucination for knowledge-intensive tasks. |

---

## Creative & Ideation Methodologies

Established creative thinking and problem-solving frameworks adapted for AI-assisted agent design.

| Methodology | Origin | Description |
|---|---|---|
| **SCAMPER** | Bob Eberle (1971) | Structured ideation through seven lenses: Substitute, Combine, Adapt, Modify, Put to other use, Eliminate, Reverse. Applied to brainstorm non-obvious agent capabilities and tool combinations. |
| **Six Thinking Hats** | Edward de Bono | Multi-perspective analysis using six distinct thinking modes: White (facts), Red (feelings), Black (caution), Yellow (optimism), Green (creativity), Blue (process). Ensures balanced evaluation of agent designs. |
| **Five Whys** | Toyota Production System | Root cause analysis by iteratively asking "why?" — peels back symptom layers to reveal fundamental requirements and constraints in agent problem definitions. |
| **SWOT / SWOTT Analysis** | Albert Humphrey | Strengths, Weaknesses, Opportunities, Threats (+ Trends) — structured competitive analysis applied to evaluating agent architecture decisions and trade-offs. |
| **TRIZ** (40 Inventive Principles) | Genrich Altshuller | Systematic innovation methodology — resolves technical contradictions using 40 inventive principles derived from analysis of millions of patents. Applied to resolving conflicting agent design requirements. |
| **Brainwriting 6-3-5** | Bernd Rohrbach | Structured parallel ideation: 6 participants generate 3 ideas each across 5 rounds, building on previous contributions — adapted for AI-assisted multi-perspective idea generation. |
| **Mind Mapping** | Tony Buzan | Visual radial organization of ideas from a central concept — used for exploring agent capability trees, tool hierarchies, and workflow dependencies. |
| **Morphological Analysis** | Fritz Zwicky | Multi-dimensional solution matrix — systematically combines options across multiple design dimensions (agent types × patterns × tools × deployment targets) to discover novel combinations. |
| **Storyboarding** | Walt Disney Studios | Visual narrative flow design — sequencing agent interactions as a story to identify gaps, friction points, and user experience improvements. |
| **Biomimicry** | Janine Benyus | Nature-inspired problem solving — applying biological strategies (swarm intelligence, neural networks, evolutionary adaptation) to agent architecture challenges. |
| **Pre-mortem Analysis** | Gary Klein | "Imagine this project has failed catastrophically — what went wrong?" — proactive failure mode identification applied before implementation to strengthen agent designs. |
| **Porter's Five Forces** | Michael Porter | Competitive analysis framework — applied to market research agents and business analysis capabilities within the pattern library. |
| **Theory of Constraints** | Eliyahu Goldratt | Identifying and elevating system bottlenecks — used to optimize agent workflow throughput and identify performance-limiting design decisions. |
| **Systems Thinking** | Multiple origins | Mapping interconnected feedback loops, leverage points, and emergent behaviors — essential for designing multi-agent systems where agents interact in complex ways. |

---

## Pressure Testing & Review Techniques

Adversarial and analytical techniques used in the wizard's design review and quality assurance phases.

| Technique | Description |
|---|---|
| **Red Team Review** | Adversarial security assessment — deliberately attacking the agent system's defenses to find vulnerabilities before deployment. |
| **Shark Tank Challenge** | Business viability stress testing — subjecting the agent design to hostile questioning about ROI, scalability, maintenance burden, and competitive alternatives. |
| **ADR (Architecture Decision Record)** | Structured documentation of design decisions — records the context, decision, alternatives considered, and consequences for every significant architecture choice. |
| **What-If Scenarios** | Assumption stress testing — systematically challenging "What if {key assumption} is wrong?" to find hidden fragilities in agent designs. |
| **Reverse Requirements** | Deliberately inverting requirements to find hidden constraints — "What if we required the opposite?" reveals unexamined assumptions. |
| **Devil's Advocate** | Systematic counterargument to every design decision — forces justification and surfaces weaknesses that consensus-driven review might miss. |
| **Chaos Monkey Scenarios** | Inspired by Netflix's Chaos Monkey — "What happens when {component} unexpectedly fails?" tests resilience and graceful degradation of agent systems. |

---

## Protocols & Interoperability Standards

| Protocol | Description |
|---|---|
| **MCP (Model Context Protocol)** | Open standard for connecting AI models to external tools and data sources — defines tool servers, stdio/SSE transports, and a standardized interface that works across frameworks. Servers include RAG, Playwright, Git, PostgreSQL, and more from the [MCP servers registry](https://github.com/modelcontextprotocol/servers/). |
| **A2A (Agent-to-Agent Protocol)** | Google's open protocol for inter-agent communication — Agent Cards (JSON) for capability discovery, standardized message passing, and cross-framework agent collaboration. |
| **GCP Model Armor** | Google Cloud's safety layer for AI systems — classifies prompts and responses against safety policies, filters harmful content, and provides audit logging for compliance. |

---

## Security & Compliance Standards

Industry standards and regulatory frameworks referenced in the wizard's security architecture and compliance configuration.

| Standard | Description |
|---|---|
| **OWASP Top 10** | The Open Web Application Security Project's definitive list of critical web application security risks — used as the baseline security testing checklist for agent API endpoints and web interfaces. |
| **OWASP ZAP / Burp Suite** | Industry-standard security scanning tools — automated vulnerability detection for web-facing agent APIs and dashboards. |
| **NIST Cybersecurity Framework** | National Institute of Standards and Technology framework — Identify, Protect, Detect, Respond, Recover structure for comprehensive security posture in GovTech and regulated domains. |
| **ISO/IEC 25010** | International standard for software quality characteristics — Functional Suitability, Performance Efficiency, Compatibility, Usability, Reliability, Security, Maintainability, Portability. |
| **HIPAA** | Health Insurance Portability and Accountability Act — healthcare data privacy and security requirements including 7-year audit retention, PHI protection, and access controls. |
| **SOC 2** | Service Organization Control 2 — trust service criteria (Security, Availability, Processing Integrity, Confidentiality, Privacy) for SaaS and cloud service providers. |
| **GDPR** | General Data Protection Regulation — EU data privacy framework covering consent, data subject rights, data minimization, and cross-border transfer requirements. |
| **FedRAMP** | Federal Risk and Authorization Management Program — US government cloud security authorization framework for federal agency deployments. |
| **Section 508 / WCAG 2.1 AA** | Accessibility standards — ensuring agent interfaces and dashboards are usable by people with disabilities, as required by US federal law and international guidelines. |
| **IEC 62443** | Industrial cybersecurity standard — OT (Operational Technology) security requirements for agents operating in manufacturing, energy, and IoT domains. |

---

## Testing & Resilience Tools

| Tool | Description |
|---|---|
| [Locust](https://locust.io/) | Python-based load testing framework — write user behavior scripts in Python to simulate thousands of concurrent users hitting agent endpoints. |
| [Toxiproxy](https://github.com/Shopify/toxiproxy) (Shopify) | Simulate network failures and degraded conditions — inject latency, timeouts, and connection resets to test agent resilience under adverse network conditions. |
| [Chaos Monkey](https://netflix.github.io/chaosmonkey/) (Netflix) | Randomly terminates instances in production — validates that agent systems survive infrastructure failures through built-in redundancy and graceful degradation. |
| [Playwright](https://playwright.dev/) | Modern browser automation framework — end-to-end testing for agent dashboards, web UIs, and browser-based agent interactions. |
| [Jest](https://jestjs.io/) | JavaScript testing framework — unit and integration testing for the Cursor extension and any JavaScript/TypeScript agent components. |
| [Cypress](https://docs.cypress.io/) | End-to-end testing framework — real browser testing with time-travel debugging for agent web interfaces. |
| [Vitest](https://vitest.dev/) | Vite-native unit testing framework — fast, ESM-first testing for modern JavaScript/TypeScript agent tooling. |
| [Testing Library](https://testing-library.com/) | User-centric DOM testing utilities — test agent UI components the way users actually interact with them, not implementation details. |
| [k6](https://k6.io/) | Modern load testing tool — JavaScript-based scripting for performance testing agent APIs with detailed metrics and thresholds. |

---

## Cloud Platform Services

Google Cloud Platform services integrated as deployment targets and infrastructure components.

| Service | Description |
|---|---|
| **Vertex AI** | Google's unified AI platform — hosts Gemini 2.5 Flash/Pro models, provides prediction endpoints, evaluation pipelines, and enterprise-grade ML operations. Primary AI backend. |
| **Cloud Run** | Serverless container platform — auto-scaling, pay-per-request deployment target for containerized agent services with built-in HTTPS and load balancing. |
| **GKE (Google Kubernetes Engine)** | Managed Kubernetes — full orchestration control for complex multi-agent deployments requiring custom networking, GPU scheduling, or advanced scaling policies. |
| **Agent Engine** | Google's managed agent runtime — handles agent lifecycle, scaling, monitoring, and integration with Vertex AI without infrastructure management. |
| **BigQuery** | Serverless data warehouse — petabyte-scale analytics and tool integration for data-processing agents that query structured datasets. |
| **Cloud Storage** | Object storage — artifact management, model storage, and data pipeline integration for agent systems. |
| **Artifact Registry** | Container image and package management — CI/CD artifact storage for agent Docker images and Python packages. |
| **Google AI Studio** | Web-based interface for Gemini API experimentation — API key generation, prompt prototyping, and model comparison. |

---

## Development Tools & Conventions

| Tool / Standard | Description |
|---|---|
| [VS Code](https://code.visualstudio.com/) | Primary IDE target — the wizard generates projects compatible with VS Code's Python extension, debugging, and terminal workflows. |
| [Cursor](https://cursor.com/) | AI-native code editor — the wizard includes a dedicated Cursor extension for inline agent development assistance. |
| [GitHub Copilot](https://github.com/features/copilot) | AI coding assistant — integrated workflow support for agent development within VS Code and compatible editors. |
| [GitHub Actions](https://github.com/features/actions) | CI/CD platform — the wizard generates CI workflows (lint → test → build → push) using GitHub Actions for automated quality gates. |
| [ruff](https://docs.astral.sh/ruff/) | Extremely fast Python linter and formatter — used in CI pipelines for consistent code quality across generated agent projects. |
| [EditorConfig](https://editorconfig.org/) | Cross-editor formatting consistency — ensures consistent indentation, line endings, and file encoding across development environments. |
| [Keep a Changelog](https://keepachangelog.com/) | Changelog formatting standard — "Guiding principle: changelogs are for humans, not machines." Adopted for project change documentation. |
| [Contributor Covenant v2.1](https://www.contributor-covenant.org/) | Community code of conduct — establishes expectations for respectful, inclusive open-source participation. |
| [JSON Schema Draft-07](https://json-schema.org/) | Schema validation standard — used for validating project configuration files and ensuring structural correctness of agent definitions. |
| [Docker](https://www.docker.com/) | Container runtime — standard packaging format for deploying agent services to Cloud Run, GKE, or any container-compatible platform. |

---

## Summary

| Category | Count |
|---|---|
| GitHub Repositories | 12 |
| Google Cloud Architecture Docs | 5 |
| Google ADK Documentation Pages | 9 |
| Prompting Guide Pages | 30+ |
| Agent Pattern Libraries | 2 (55+ patterns combined) |
| Core Frameworks & Libraries | 11 |
| AI / LLM Techniques | 11 |
| Creative & Ideation Methodologies | 14 |
| Pressure Testing Techniques | 7 |
| Protocols & Standards | 3 |
| Security & Compliance Standards | 10 |
| Testing & Resilience Tools | 9 |
| Cloud Platform Services | 8 |
| Development Tools & Conventions | 10 |
| **Total Unique Sources** | **140+** |

---

*This document catalogs the enterprise-grade sources, research, frameworks, and methodologies that informed the Agent Orchestration Builder. Each source was studied, adapted, and synthesized into the wizard's guided workflow for building production-ready agentic AI systems.*
