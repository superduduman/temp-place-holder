# AOB Module Index

> **Purpose**: Quick-lookup table mapping every `core/` module to its wizard step coverage.
> This is NOT a reference doc — it's a map. For details, read the linked step file or the source code.

## How to Use This File

- **AI assistants**: Load this file to find which step file covers a topic the user asks about
- **Developers**: Use this to navigate from a core/ module to its wizard documentation
- **Maintainers**: When adding a new core/ module, add a row here and update the relevant step file

---

## Module → Step File Map

### Agent Framework

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/agents/base_agent.py` | `BaseAgent` | 13-step run() pipeline, 8 lifecycle hooks, 11 attributes | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| `core/models/agent_models.py` | `AgentConfig`, `AgentType`, `WorkflowPattern`, `ComplianceLevel` | 6 enums (53 values), 17 Pydantic models, 180+ fields | [00-project-setup.md](00-project-setup.md), [04-design/step-01-config.md](04-design/step-01-config.md) |
| `core/models/execution.py` | `ErrorType`, `SuggestedAction`, `NodeType`, `ExecutionContext`, `ExecutionTrace` | 27 types, 180+ fields — error classification, tracing, lineage | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |

### LLM Providers

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/providers/__init__.py` | `BaseLLMProvider`, `create_llm_provider()` | ABC with generate/stream_generate/count_tokens; factory function | [03-architecture/step-01-pattern.md](03-architecture/step-01-pattern.md) |
| `core/providers/gemini_provider.py` | `GeminiProvider` | Google AI Studio REST backend, mock mode, LLMCallRecord integration | [03-architecture/step-01-pattern.md](03-architecture/step-01-pattern.md) |
| `core/providers/vertex_provider.py` | `VertexAIProvider` | Vertex AI backend, supports claude/llama/mistral via _NON_GEMINI_PREFIXES | [03-architecture/step-01-pattern.md](03-architecture/step-01-pattern.md) |

### Configuration

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/config.py` | `Settings` (29 fields), `LLMBackend`, `ComplianceMode`, `LogLevel` | Central config, env var prefix ENTERPRISE_AGENT_*, compliance presets, input validation limits | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [03-architecture/step-01-pattern.md](03-architecture/step-01-pattern.md) |
| `core/exceptions.py` | `AOBError`, `InputValidationError`, `SafetyBlockedError`, `CostLimitExceededError`, `ProviderError`, `ConfigurationError`, `OutputValidationError` | Typed exception hierarchy with error codes (AOB-001 through AOB-006), user messages, remediation | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |

### Tools & Utilities

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/agentic_utils.py` | `Tool`, `@tool`, `ToolRegistry`, `ChatHistory`, `FixedFirstChatHistory` | Tool system + chat history + build_prompt + extract_tag_content | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| `core/tools/calculator.py` | `calculator` tool | Math expression evaluator (AST-based) | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| `core/tools/code_executor.py` | `execute_code` tool | Sandboxed Python execution | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| `core/tools/file_reader.py` | `read_file` tool | File content reader | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| `core/tools/http_request.py` | `http_get`, `http_post` tools | HTTP client with timeout and retry | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| `core/tools/web_search.py` | `web_search` tool | Google CSE search with mock fallback | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| `core/tools/bigquery_tool.py` | `BigQueryTool`, `QueryEstimate`, `QueryResult` | Cost-guarded BigQuery queries with dry-run, row limits, quota handling | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |

### Enterprise Features

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/governance/safety_monitor.py` | `SafetyMonitor`, `SafetyAction`, `SafetyResult` | 13 injection + 5 exfil + 7 dangerous-arg patterns, _DANGEROUS_TOOLS | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) |
| `core/security/pii_patterns.py` | `PII_PATTERNS`, `PII_PATTERN_STRINGS` | 16 PII regex patterns in 6 categories | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |
| `core/security/security_agent.py` | `SecurityAgent`, `HIPAA_RULES`, `SOC2_RULES`, `GDPR_RULES` | 37 compliance rules (15+10+12), audit_compliance() | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [06-review/step-02-expert-panel.md](06-review/step-02-expert-panel.md) |
| `core/human_review.py` | `HumanReviewManager`, `ReviewDecision`, `HumanReviewRequest` | Approval queue with 15-field requests, JSON persistence | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [03-architecture/step-05-review.md](03-architecture/step-05-review.md) §1b |
| `core/memory.py` | `MemoryStore`, `MemoryType`, `DataClassification`, `MemoryRecord` | Session/long-term/profile memory with retention + classification | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) |
| `core/retry.py` | `RetryEngine`, `RetryEvent`, `EscalationEvent`, `EscalationManager` | 3-level escalation (retry → model upgrade → human review) | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) |
| `core/governance/prompt_governance.py` | `PromptGovernance`, `PromptVersion` | SHA-256 prompt versioning, diff(), register/list/get | [07-documentation/step-01-docs.md](07-documentation/step-01-docs.md) |
| `core/governance/output_governance.py` | `OutputType`, `RiskLevel`, `OutputClassification` | Auto-classify output type + risk level + PII presence | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [03-architecture/step-04b-support-agents.md](03-architecture/step-04b-support-agents.md), [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |

### Logging & Tracing

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/logging/__init__.py` | `EnterpriseLogger`, `logger` singleton | Central facade: standard + structured + dimension-aware logging | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| `core/logging/dimensions.py` | `LogDimension` (18 fields), `ComplianceFramework`, `SecurityClassification`, `ExecutionPhase` | 18-dimension structured logging, DimensionLoggerMixin | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| `core/logging/trace.py` | `TraceCollector`, `_NodeBuilder` | Context-manager tracing: `with collector.node(...)`, finalize + save | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| `core/logging/snapshot.py` | `ExecutionSnapshot`, `SnapshotStore`, `compare_snapshots()` | Execution capture + diff for regression detection | [08-testing/step-01-test.md](08-testing/step-01-test.md) |
| `core/logging/cost_tracker.py` | `CostTracker`, `CostRecord`, `MODEL_PRICING` | Per-request cost tracking, multi-tenant methods, budget alerts | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) |

### Knowledge Module

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/knowledge/knowledge_agent.py` | `KnowledgeAgent` | learn_directory/files/bigquery, get_prompt_context, apply_answers | [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |
| `core/knowledge/sampler.py` | `sample_csv`, `sample_json`, `sample_file`, `sample_bigquery_table` | Data sampling returning DataEntity with FieldDescriptors | [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |
| `core/knowledge/ontology.py` | `DataSource`, `DataCategory`, `DataEntity`, `FieldDescriptor`, `FieldType`, `ConfidenceLevel`, `StorageBackend` | Hierarchical data model: source → categories → entities → fields | [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |
| `core/knowledge/questionnaire.py` | `QuestionType`, `UncertaintyReason`, `Question`, `Questionnaire` | 5 question types, 9 uncertainty reasons, 4 generators, markdown round-trip | [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |
| `core/knowledge/storage.py` | `OntologyStorage`, `YAMLStorage`, `BigQueryStorage`, `HybridStorage`, `create_storage()` | Storage backend ABC + 3 implementations + factory | [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |

### Patterns & Code Generation

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/patterns/__init__.py` | `AgentPatternRegistry`, `PatternMetadata`, `PatternCategory` | 47 registered patterns: Foundation(8), System(14), Advanced(15), Agent(10). 60 total in wizard catalog (adds Protocol & Infrastructure(9), Prompt Engineering & Trust(5)) | [02-ideation/step-01-options.md](02-ideation/step-01-options.md), [02-ideation/step-04-recommend.md](02-ideation/step-04-recommend.md) |
| `core/templates/agent_generator.py` | `AgentGenerator` | 18 methods, 8 workflow renderers, 3 Jinja2 templates, generates 8 files | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| `core/workflows/langgraph_workflows.py` | `WorkflowState`, 5 factory functions | create_linear/branching/parallel/reflection/react workflow factories | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |

### Diagnostics & Review

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/diagnostics/engine.py` | `DiagnosticsEngine`, `DiagnosticCategory` (5), `DiagnosticFinding`, `DiagnosticReport`, `ParsedAgent` | 5 analyzers, scored report (0.0–1.0), _PATTERN_TYPE_AFFINITY | [06-review/step-01-devils-advocate.md](06-review/step-01-devils-advocate.md) |
| `core/review/engine.py` | `ReviewEngine`, `ReviewCategory` (10), `ReviewFinding`, `ReviewReport`, `ReviewScope` | 10 analyzers, _SECRET_PATTERNS (5), _VULN_PATTERNS (8) | [06-review/step-01-devils-advocate.md](06-review/step-01-devils-advocate.md), [06-review/step-02-expert-panel.md](06-review/step-02-expert-panel.md) |

### Testing & Deployment

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/testing/csv_harness.py` | `CSVTestHarness`, `TestCase`, `TestResult`, `TestSuiteResult` | Data-driven CSV testing, AgentCallable type, generate_sample_csv() | [08-testing/step-01-test.md](08-testing/step-01-test.md) |
| `core/deployment/packager.py` | `AgentPackager` | Docker/K8s/CI/ZIP targets with embedded templates | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| `core/dashboard.py` | `Dashboard` | 14 metrics from .traces/ (success rate, costs, latency percentiles) | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |

### Operational Tooling

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/operations/__init__.py` | Package: 15 exports | Re-exports from all 5 ops submodules | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) §9 |
| `core/operations/alerting.py` | `AlertEngine`, `AlertRule`, `AlertChannel`, `default_alert_rules()` | Log-based alerting (optional email) for error rate, cost, latency, consecutive errors | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) §9 |
| `core/operations/structured_logging.py` | `StructuredFormatter`, `CorrelationContext`, `setup_logging()`, `log_context()`, `@with_correlation` | JSON structured logging with correlation ID propagation via contextvars | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) §9 |
| `core/operations/trace_logger.py` | `TraceLogger`, `TraceRecord`, `TraceWriter`, `JSONLTraceWriter`, `BigQueryTraceWriter`, `@trace` | JSONL execution tracing with nested spans, ASCII tree summary, optional BigQuery export | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) §9 |
| `core/operations/health_check.py` | `HealthChecker`, `HealthReport`, `HealthStatus`, `check_llm_health()`, `check_bigquery_health()`, `check_disk_health()` | Pure-Python dependency health checks with CLI runner | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| `core/operations/runbook_generator.py` | `generate_runbook()`, `RunbookSection` | Auto-generates 10-section Markdown runbook tailored to agent config | [07-documentation/step-01-docs.md](07-documentation/step-01-docs.md) |

### Wizard & CLI

| Module | Key Exports | One-line Description | Covered In |
|--------|-------------|---------------------|------------|
| `core/wizard/__init__.py` | `WizardEngine`, `WizardPhase` (10), `CreativeTechnique` (7), `WizardContext` | Phase transitions, 10 handler methods, creative technique enum | [wizard-facilitator.md](wizard-facilitator.md) |
| `core/wizard/project_schema.py` | `ProjectYaml`, `ProjectMeta`, `WizardState`, `ArchitectureSection`, `DesignSection`, `TeamSection` (26 models) | Pydantic models mirroring `project-yaml-schema.yaml` with enum, regex, and cross-section validators | [00-project-setup.md](00-project-setup.md) |
| `core/wizard/project_io.py` | `load_project()`, `save_project()`, `update_project()`, `create_project()`, `find_projects()`, `project_to_agent_config()`, `project_to_team_config()` | Project.yaml persistence: read/write/merge/discover with AgentConfig/TeamConfig bridge | [00-project-setup.md](00-project-setup.md) |
| `core/wizard/manifest.py` | `generate_aob_manifest()`, `write_manifest()` | Agent build lineage: AOB version, wizard step checksums, timestamp, platform | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| `core/cli.py` | `build_parser()`, 16 subcommands | wizard, generate, scan, compliance, patterns, cost, diagnose, review, knowledge-*, dashboard, human-review | [08-testing/step-01-test.md](08-testing/step-01-test.md), [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |

### Process Enforcement & State Tracking

| File | Purpose | Related To |
|------|---------|------------|
| `.github/skills/aob-wizard/wizard-steps/templates/project-state.yaml` | State file template — AI's external memory for position, decisions, breadcrumbs | [STATE-PROTOCOL.md](STATE-PROTOCOL.md) |
| `.github/skills/aob-wizard/wizard-steps/STATE-PROTOCOL.md` | 6-rule protocol for how the AI reads/updates the state file | [wizard-facilitator.md](wizard-facilitator.md) Rule 6b |
| `.github/skills/aob-wizard/wizard-steps/QUICK-REFERENCE.md` | Human quick reference — red flags, recovery commands, validation | — |
| `.github/skills/aob-wizard/wizard-steps/scripts/validate.ps1` | Windows PowerShell validator — checks actual files per phase | `.vscode/tasks.json` |
| `.github/skills/aob-wizard/wizard-steps/scripts/validate.sh` | Mac/Linux bash validator — mirrors validate.ps1 | `.vscode/tasks.json` |
| `.vscode/tasks.json` | Cross-platform task runner for validation (3 tasks) | validate.ps1, validate.sh |
| `.cursorrules` | Cursor system prompt — state-file-centric instructions | [STATE-PROTOCOL.md](STATE-PROTOCOL.md) |
| `.github/copilot-instructions.md` | VS Code Copilot system prompt — mirrors .cursorrules | [STATE-PROTOCOL.md](STATE-PROTOCOL.md) |

---

## Quick Lookup: "I need X, where do I look?"

| I need to... | Go to |
|-------------|-------|
| Start the wizard / see all modes | [WIZARD-START.md](WIZARD-START.md) |
| Diagnose an existing repo | [diagnose/step-01-repo-scan.md](diagnose/step-01-repo-scan.md) |
| Run enterprise readiness assessment (15 categories) | [diagnose/step-02-assessment.md](diagnose/step-02-assessment.md) |
| View enterprise readiness scorecard | [diagnose/step-03-scorecard.md](diagnose/step-03-scorecard.md) |
| Get prioritized enhancement roadmap | [diagnose/step-04-enhance.md](diagnose/step-04-enhance.md) |
| Jump to a specific capability | [WIZARD-START.md](WIZARD-START.md) → choose [S] |
| Browse patterns and features | [WIZARD-START.md](WIZARD-START.md) → choose [L] |
| Explore requirements deeply / brainstorm | [01-discovery/step-02b-exploration.md](01-discovery/step-02b-exploration.md) |
| Understand what patterns/agent types exist | [02-ideation/step-01-options.md](02-ideation/step-01-options.md) |
| Configure LLM provider (Gemini REST vs Vertex AI) | [03-architecture/step-01-pattern.md](03-architecture/step-01-pattern.md) |
| Add a built-in or custom tool | [03-architecture/step-02-tools.md](03-architecture/step-02-tools.md) |
| Enable PII redaction / safety monitoring | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) |
| Set up human-in-the-loop approval | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md), [03-architecture/step-05-review.md](03-architecture/step-05-review.md) §1b |
| Configure cost tracking and budgets | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) |
| Add support agents (validator/evaluator/guardian) | [03-architecture/step-04b-support-agents.md](03-architecture/step-04b-support-agents.md) |
| Externalize prompts to files | [04-design/step-01-config.md](04-design/step-01-config.md) §3b |
| Connect to BigQuery / scan data files | [01-discovery/step-03-data-sources.md](01-discovery/step-03-data-sources.md) |
| Understand the BaseAgent execution pipeline | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| Generate agent code from config | [05-generation/step-01-generate.md](05-generation/step-01-generate.md) |
| Run a security/architecture review | [06-review/step-01-devils-advocate.md](06-review/step-01-devils-advocate.md) |
| Check compliance (HIPAA/SOC2/GDPR) | [06-review/step-02-expert-panel.md](06-review/step-02-expert-panel.md) |
| Track prompt versions for audit | [07-documentation/step-01-docs.md](07-documentation/step-01-docs.md) |
| Write CSV-based tests | [08-testing/step-01-test.md](08-testing/step-01-test.md) |
| Compare execution snapshots | [08-testing/step-01-test.md](08-testing/step-01-test.md) |
| Use CLI for diagnosis/review | [08-testing/step-01-test.md](08-testing/step-01-test.md), [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| Deploy (Docker/K8s/CI/ZIP) | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| View dashboard metrics | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| Configure alerting / structured logging / tracing | [03-architecture/step-03-enterprise.md](03-architecture/step-03-enterprise.md) §9 |
| Run health checks on agent dependencies | [09-deployment/step-01-deploy.md](09-deployment/step-01-deploy.md) |
| Generate an operational runbook | [07-documentation/step-01-docs.md](07-documentation/step-01-docs.md) |
| Understand the overall wizard flow | [wizard-facilitator.md](wizard-facilitator.md) |

---

*Last updated: 2026-03-09 -- Covers all 41 core/ modules across 30 wizard step files (26 build + 4 diagnose).*
