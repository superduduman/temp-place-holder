# Phase 1 — Discovery: Step 3 — Data Sources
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
> `READING: step-03-data-sources.md -- Rule 1: [quote Rule 1 below]`
> If you cannot produce this line, STOP -- you have not read the file.
>

> 1. Start response with: `📍 Phase 1 — Discovery > Step 3: Data Sources`
> 2. Ask about data sources using the questions in this file — do NOT improvise
> 3. Ask 2–3 questions at a time, STOP and WAIT for answers
> 4. If the user has data files, offer to scan them with Knowledge Discovery
> 5. Do NOT open `core/` Python files — trust the module references below
> 6. Do NOT suggest architecture or patterns yet — still in Discovery
>
> ## ❌ SYSTEM FAILURE — if you do any of these, the wizard has failed
>
> - ❌ Skipping data source exploration and moving to constraints
> - ❌ Improvising data questions not in this file
> - ❌ Opening `core/knowledge/*.py` source files
> - ❌ Suggesting specific tools or integrations (that's Architecture)
> - ❌ Asking all data source questions at once
> - ❌ Presenting your own version of a table, checklist, or criteria instead of the file's content
> - ❌ Summarizing or skipping entries in a MUST PRESENT block
> **Purpose:** Understand where the agent's data lives, how to access it,
> and what the data looks like. This is critical — many agents fail because
> the data source wasn't properly understood.

---

## Core Module References

> **Modules used in this step:**
>
> - `core/knowledge/knowledge_agent.py` → `KnowledgeAgent` — the brain
>   of data discovery. It can:
>   1. **Discover** data files by scanning a directory
>   2. **Sample** each source (column names, types, 2-3 cell values)
>   3. **Classify** entities into a hierarchical category tree
>   4. **Detect relationships** between entities (shared column names)
>   5. **Persist** the ontology as YAML and/or BigQuery tables
>   6. **Generate questionnaires** for uncertain classifications
>   7. **Inject context** into other agents via `get_prompt_context()`
>   8. **Bulk-learn** from a CSV manifest via `learn_from_manifest()`
>
>   Key methods:
>   - `learn_directory(path)` → scan a folder of files
>   - `learn_files([paths])` → learn from specific files
>   - `learn_bigquery_tables(project, dataset, tables)` → learn BQ tables
>   - `learn_from_manifest(csv_path, mode)` → bulk-learn from CSV manifest
>   - `get_prompt_context()` → compact text block for LLM injection
>   - `apply_answers(questionnaire_path)` → refine from user feedback
>
> - `core/knowledge/csv_manifest.py` → Bulk data source configuration:
>
>   Two CSV formats for declaring datasets/tables at scale:
>   - **Minimal:** `project_id, dataset, table_name, sensitivity,
>     pii_present, description`
>   - **Extended:** adds `variable_name, variable_type,
>     variable_description, example_values` for pre-documenting columns
>
>   Key functions:
>   - `generate_minimal_csv(sources)` → pre-populated CSV template
>   - `generate_extended_csv(sources)` → extended with variable columns
>   - `parse_manifest_csv(path)` → auto-detects format by headers
>   - `validate_manifest(rows)` → returns list of error messages
>   - `group_by_dataset(rows)` → groups by `(project_id, dataset)`
>
>   Three processing modes (passed to `learn_from_manifest()`):
>   - `auto` — connect to BQ, sample tables, build ontology
>   - `csv_only` — build from CSV only (no GCP access needed)
>   - `validate` — build from CSV AND cross-check against live BQ
>
> - `core/knowledge/sampler.py` → Supported formats and functions:
>
>   | Function               | Formats                          |
>   |------------------------|----------------------------------|
>   | `sample_csv(path)`     | `.csv`                           |
>   | `sample_json(path)`    | `.json`, `.jsonl`, `.ndjson`     |
>   | `sample_file(path)`    | Auto-detect (all above + `.parquet`, `.pq`) |
>   | `sample_bigquery_table(project, dataset, table)` | BigQuery tables |
>   | `list_bigquery_tables(project, dataset)` | Enumerate all tables in a dataset |
>
>   Each sampler returns a `DataEntity` with:
>   - Entity name (from filename/table name)
>   - List of `FieldDescriptor` objects (column name, type, 2-3 sample values)
>
> - `core/knowledge/ontology.py` → Data model:
>
>   ```
>   DataSource (top level)
>   ├── source_id, name, version, storage_backend
>   └── categories: List[DataCategory]
>       ├── category_name, description
>       └── entities: List[DataEntity]
>           ├── entity_name, source_file, record_count
>           └── fields: List[FieldDescriptor]
>               ├── name, field_type (FieldType enum)
>               ├── samples: List[FieldSample]  (2-3 real values)
>               ├── confidence: ConfidenceLevel
>               └── pii_flag: bool
>   ```
>
>   `FieldType` enum: `STRING`, `INTEGER`, `FLOAT`, `BOOLEAN`,
>   `DATETIME`, `ARRAY`, `OBJECT`, `UNKNOWN`
>
>   `ConfidenceLevel` enum: `HIGH`, `MEDIUM`, `LOW`, `UNCERTAIN`
>
>   `StorageBackend` enum: `YAML`, `BIGQUERY`, `HYBRID`
>
> - `core/knowledge/questionnaire.py` → When the KnowledgeAgent is
>   uncertain about a field's category, PII status, or relationships,
>   it generates a Markdown questionnaire file the user can fill in.
>
>   `QuestionType` enum: `YES_NO`, `MULTIPLE_CHOICE`, `FREE_TEXT`,
>   `CONFIRM`, `SELECT_MANY`
>
>   `UncertaintyReason` enum (9 values): `AMBIGUOUS_COLUMN_NAME`,
>   `UNCLEAR_DATA_TYPE`, `POSSIBLE_PII`, `UNKNOWN_RELATIONSHIP`,
>   `DUPLICATE_ENTITY`, `MISSING_DESCRIPTION`, `CATEGORY_OVERLAP`,
>   `LOW_SAMPLE_SIZE`, `CONFLICTING_TYPES`
>
>   `Question` dataclass (10 fields): `question_id`, `text`,
>   `question_type`, `uncertainty_reason`, `entity_name`,
>   `field_name`, `options` (List[str]), `default_answer`,
>   `context`, `metadata`
>
>   `Questionnaire` dataclass (7 fields): `questionnaire_id`,
>   `source_id`, `title`, `description`, `questions` (List[Question]),
>   `created_at`, `version`
>
>   4 question generator functions:
>   - `generate_field_clarification(entity, field)` → unclear type
>   - `generate_category_question(entity)` → category assignment
>   - `generate_relationship_question(entity_a, entity_b)` → links
>   - `generate_pii_question(entity, field)` → PII confirmation
>
>   `render_questionnaire_markdown(questionnaire)` → serializes to
>   Markdown file the user can fill in, then
>   `parse_questionnaire_answers(md_path)` → reads answers back
>
> - `core/knowledge/storage.py` → Storage backends:
>   - `OntologyStorage` abstract base class — 4 abstract methods:
>     `save(data_source)`, `load(source_id)`, `list_sources()`,
>     `delete(source_id)`
>   - `YAMLStorage(base_dir)` — local file-based, stores one YAML
>     per DataSource in `{base_dir}/{source_id}.yaml`
>   - `BigQueryStorage(project, dataset)` — GCP BigQuery backend,
>     stores ontology tables
>   - `HybridStorage(yaml_dir, project, dataset)` — dual-write to
>     both YAML + BigQuery for local dev + cloud sync
>   - `create_storage(backend: StorageBackend, **kwargs)` → factory
>     that returns the correct backend implementation
>
> - `core/security/pii_patterns.py` → 16 PII regex patterns used by
>   both `SafetyMonitor` and `SecurityAgent` for PII detection:
>
>   | Category     | Patterns                                    |
>   |-------------|---------------------------------------------|
>   | Identity    | SSN, SSN-no-dash, Passport, Driver's License|
>   | Contact     | Email, US Phone, International Phone        |
>   | Financial   | Credit Card, IBAN, Bank Account             |
>   | Network     | IPv4, IPv6, MAC Address                     |
>   | Healthcare  | MRN (Medical Record Number), DEA Number     |
>   | Dates       | Date of Birth (MM/DD/YYYY)                  |
>
>   The KnowledgeAgent also checks **column names** against its own
>   PII heuristic: `ssn|social_sec|email|phone|address|birth_date|
>   dob|credit_card|passport|license|salary|income|bank_account`

---

## Instructions

### 1. Ask about data sources

```
Now let's talk about where your data lives. This is really important
because it affects how we build the agent.

Where does your data come from? (Pick all that apply)

  📊 **BigQuery** — Google's cloud data warehouse
  🗄️ **Database** — PostgreSQL, MySQL, SQL Server, MongoDB, etc.
  📁 **Files** — CSV, JSON, Excel, Parquet files
  🌐 **APIs** — REST APIs, webhooks, third-party services
  💬 **User input** — People type things in directly
  📧 **Messages** — Email, Slack, support tickets, chat
  🔗 **Other** — Tell me what you've got

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[PT]  Challenge this choice before I commit
[P]   Pause & save progress

Or just describe what you're thinking — I'll work with that too.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** The answer drives everything below.

### 2. Follow up based on their data source

#### If BigQuery

This is a deep path — BigQuery has specific setup and the Knowledge
Agent has full BigQuery support:

```
Great, BigQuery! Let me understand your setup:

  a) **GCP Project:** What's your Google Cloud project ID?
     (Something like "my-company-prod" or "analytics-123")

  b) **Dataset:** Which dataset(s) are your tables in?
     (e.g., "analytics", "customer_data", "raw_events")

  c) **Tables:** Which specific tables does this agent need?
     If you're not sure, tell me the general area and I can help.

  d) **Access:** How does your team access BigQuery currently?
     - Google Cloud Console (web browser)
     - Python/SQL scripts
     - BI tools (Looker, Data Studio, Tableau)
     - Through an API or SDK

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

After they answer, dig into the tables:

```
Let's understand those tables better:

For each table you mentioned:
  - What kind of data? (Events? Customer records? Metrics? Logs?)
  - Roughly how many rows? (Thousands? Millions? Billions?)
  - How often updated? (Real-time streaming? Daily batch? Weekly?)
  - Any particularly important columns?
  - Any columns with sensitive data (names, emails, IDs)?

If you're not sure about some of these, that's totally fine — our
Knowledge Discovery can scan your tables automatically.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**Offer Knowledge Discovery (BigQuery path):**

```
💡 AOB has a built-in Knowledge Discovery system that can:

  ✅ Connect to your BigQuery tables
  ✅ Sample the data (reads ~3 rows per table — never modifies anything)
  ✅ Map out the structure (columns, data types, sample values)
  ✅ Detect relationships between tables (shared column names)
  ✅ Flag potential PII (checks 16 patterns: SSN, email, phone, etc.)
  ✅ Build a data ontology your agent can use for smarter queries
  ✅ Generate questions if anything is unclear

The ontology it builds gets injected into your agent's context so
it "knows" your data structure without you having to explain it.

Would you like to set that up?

Prerequisites:
  - Your GCP project ID (you mentioned "{project}")
  - BigQuery read access (your Google account or a service account)
  - Python environment with `google-cloud-bigquery` package

💡 Vertex AI Tip: If your data lives in BigQuery, Vertex AI
Search can index your BigQuery tables and serve them as a
grounding data store for your agent. Combined with AOB's
Knowledge Discovery ontology, this gives your agent both
structured understanding (ontology) and semantic search
(Vertex AI Search) over the same data. See PATTERN-052
(Grounded Generation).

  [Y] Yes, let's discover my tables
  [N] No, I'll describe them manually
  [L] Later — save this for the Architecture phase
```

### 2b. CSV Manifest — Bulk Data Source Configuration

If the user has **many datasets or tables** (more than ~5), offer the
CSV manifest approach instead of asking about each one individually.
This is especially useful for enterprise environments with dozens or
hundreds of BigQuery tables.

> **When to offer:** The user mentions many datasets/tables, or says
> things like "we have a lot of tables", "there are too many to list",
> or "can I just give you a list?"

```
You've got a lot of data sources — let's make this easier!

Instead of going through each table one by one, AOB can generate a
**CSV manifest** you can fill in (or review) with all your tables.

Here's how it works:

  📄 **Step 1:** I generate a CSV file pre-populated with what we
     know so far (project IDs, datasets you mentioned)

  ✏️ **Step 2:** You open the CSV and:
     - Add any tables I missed
     - Fill in descriptions and sensitivity levels
     - Optionally add column-level detail (extended format)

  🔍 **Step 3:** AOB processes the manifest and builds the ontology

Two formats available:

┌─────────────────────────────────────────────────────────────┐
│  📋 **Minimal Format**                                      │
│                                                             │
│  Columns: project_id, dataset, table_name, sensitivity,     │
│           pii_present, description                          │
│                                                             │
│  Best for: Quick setup, you'll let auto-discovery fill in   │
│  column details by scanning the actual tables               │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│  📊 **Extended Format**                                     │
│                                                             │
│  Columns: (all minimal columns) + variable_name,            │
│           variable_type, variable_description,              │
│           example_values                                    │
│                                                             │
│  Best for: You already know your columns well, or you       │
│  don't have BQ access right now and want to document        │
│  the schema manually                                       │
└─────────────────────────────────────────────────────────────┘

Which format would you like?
  [M] Minimal — I'll let AOB discover the columns
  [E] Extended — I want to document columns up front
  [S] Skip — I'll add tables one by one instead

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them choose a format.

**After they choose a format, generate the CSV and show it:**

```
I've generated a CSV manifest at `knowledge/data-manifest.csv`
with {N} rows pre-populated from what you've told me.

Please review and edit the file:
  - Add any missing tables (one row per table)
  - Set sensitivity: public | internal | confidential | regulated
  - Set pii_present: true | false
  - Add descriptions (optional but helpful)
{If extended: - Add variable_name, variable_type, variable_description
  - Add example_values for important columns}

When you're done editing, tell me and I'll process it.
```

> 🛑 **STOP and WAIT.** Let them review/edit the CSV.

**After they confirm the CSV is ready, choose processing mode:**

```
Great! Now, how should I process the manifest?

  [A] **Auto-discover** — Connect to BigQuery and sample each table
      listed in the CSV. Builds the richest ontology with real data.
      Requires: BQ read access + `google-cloud-bigquery` package

  [O] **CSV only** — Build the ontology from just the CSV data.
      No BigQuery connection needed. Good for:
      - Working offline
      - Documenting tables you can't access right now
      - Pre-planning before getting BQ credentials

  [V] **Validate** — Build from CSV AND cross-check against live
      BigQuery. Flags any mismatches:
      - Tables in CSV but not in BQ (or vice versa)
      - Column types that don't match
      Best for: Verifying your documentation is accurate

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them choose the processing mode.

**After processing:**

```
📊 **Manifest Processing Complete**

  Tables processed: {N}
  Entities discovered: {N}
  Fields discovered: {N}
  Categories assigned: {N}
  Relationships found: {N}
  {If uncertainties > 0:
  ❓ Clarification questions: {N}
     A questionnaire has been saved to `knowledge/questionnaire-{id}.md`
     You can review and answer the questions to improve the ontology.
  }

{If validate mode and mismatches found:
  ⚠️ **Validation issues found:**
  {list of mismatches}
}

The ontology has been saved to `{ontology_path}`.
```

#### If Database (non-BigQuery)

```
What kind of database?
  - PostgreSQL / MySQL / MariaDB
  - SQL Server
  - MongoDB (NoSQL)
  - SQLite
  - Other: ___

And:
  - How many tables/collections does the agent need to access?
  - Read-only or does the agent need to write back?
  - Cloud-hosted or on-premises?
  - Is there an existing API in front of the database, or would the
    agent connect directly?

Note: AOB's built-in tools include `http_request` for API access.
For direct database access, we'll create a custom tool using the
`@tool` decorator from `core/agentic_utils.py`.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them describe their database setup.

#### If Files (CSV, JSON, Parquet, etc.)

```
Tell me about the files:
  - What format?

    AOB natively understands these (Knowledge Discovery compatible):
      ✅ CSV, JSON, JSON Lines (.jsonl), Parquet (.parquet, .pq)

    These need custom handling:
      ⚠️ Excel (.xlsx), XML, PDF, plain text

  - Where do they live? (Local folder? Cloud storage? S3? GCS?)
  - How many files? A few fixed ones, or a growing collection?
  - Do new files appear regularly?
  - How big? (KBs? MBs? GBs per file?)
```

**If they have compatible files, offer Knowledge Discovery:**

```
💡 Since you have {CSV/JSON/Parquet} files, I can scan them with
Knowledge Discovery right now to understand their structure.

Just tell me the folder path and I'll use the Knowledge Agent to:
  - Read column names and data types
  - Sample 2-3 values from each column
  - Detect any PII in column names
  - Build a data map for your agent

  [Y] Yes, scan my files now
  [N] No, I'll describe them

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them choose before proceeding.

#### If APIs

```
Tell me about the APIs:
  - REST API, GraphQL, gRPC, or something else?
  - Internal company API or third-party service?
  - Authentication? (API key? OAuth? JWT? Service account?)
  - Response format? (JSON? XML?)
  - Rate limits? (requests per minute/second?)
  - Is there API documentation (Swagger/OpenAPI spec)?

Note: AOB includes `http_get` and `http_post` tools in
`core/tools/http_request.py` with built-in timeout and retry.
For authenticated APIs, we'll configure the credentials in `.env`.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them describe their API setup.

#### If User Input / Messages

```
Tell me about the input:
  - Where do messages come from? (Chat? Email? Form?
    Support system like Zendesk/ServiceNow/Freshdesk?)
  - What does a typical message look like? Can you give an example?
  - How many messages per day/hour?
  - Is there any structure, or is it free-form text?
  - In how many languages?

Note: If this is conversational, AOB's `ChatHistory` utility
(core/agentic_utils.py) handles multi-turn context with configurable
buffer sizes and can pin system prompts.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them describe their input flow.

#### If Multiple Sources

```
You mentioned multiple data sources. Let me understand how they
relate:

  - Do they share any common IDs or keys? (customer_id appearing
    in both BigQuery and your API?)
  - Does the agent combine data from these sources, or use them
    independently?
  - Is there a primary source with secondaries that enrich it?
  - What's the flow? (Read from A → process → write to B?)

For multi-source agents, the Knowledge Agent can build a unified
ontology that maps relationships across all your sources.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.** Let them explain the relationships between sources.

### 3. Understand data sensitivity

> **MUST PRESENT** -- Always ask these sensitivity questions regardless
> of data source type. The answers directly drive Phase 3 compliance settings.

Regardless of the data source, always probe sensitivity. This
directly maps to compliance and security settings in Phase 3.

```
One important question about data sensitivity:

Does this data contain any of the following?

  🏥 **Health/medical info** (HIPAA territory)
     Examples: Patient records, diagnoses, prescriptions, MRNs
     → Triggers: HIPAA compliance rules (15 rules in AOB)

  💳 **Payment/financial data** (PCI-DSS territory)
     Examples: Credit cards, bank accounts, transaction amounts
     → Triggers: PII redaction, encryption requirements

  👤 **Personal information** (general PII)
     Examples: Names, emails, phones, SSNs, addresses
     → Triggers: PII detection (16 patterns) and optional redaction

  🔒 **Proprietary/confidential business data**
     Examples: Trade secrets, internal metrics, strategy docs
     → Triggers: Data exfiltration checks, access controls

  🌍 **Data from/about EU residents** (GDPR territory)
     Examples: Any personal data of EU individuals
     → Triggers: GDPR compliance rules (12 rules in AOB)

  ✅ **None of the above** — non-sensitive data
     → Simpler setup, basic safety checks only

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

**Map their sensitivity answers to project.yaml fields:**

| Sensitivity          | `complianceMode`     | `complianceLevel` | Features Triggered                          |
|---------------------|---------------------|--------------------|---------------------------------------------|
| Health/medical       | `HIPAA`             | `enterprise`       | 15 HIPAA rules, PII redaction, audit trail  |
| Financial            | `SOC2`              | `enterprise`       | 10 SOC2 rules, PII redaction                |
| EU personal data     | `GDPR`              | `enterprise`       | 12 GDPR rules, PII redaction, data residency|
| General PII          | `NONE`              | `standard`         | PII detection + optional redaction          |
| Confidential biz     | `NONE`              | `standard`         | Data exfiltration checks                    |
| Non-sensitive        | `NONE`              | `basic`            | Basic safety checks only                    |

> 💡 **Vertex AI Tip:** For sensitive data (HIPAA, PCI-DSS, GDPR), Vertex AI
> provides data residency controls — your data never leaves the GCP
> region you specify. When combined with AOB's PII detection and
> compliance rule engine, this creates an end-to-end data protection
> pipeline from storage through processing to output.

### 4. Storage backend for Knowledge Agent

If the user's agent will use Knowledge Discovery (data ontology),
help them choose where the ontology is stored.

```
If you plan to use Knowledge Discovery (which we offered earlier),
the ontology — the structured map of your data — needs to be stored
somewhere. AOB supports three backends:

┌─────────────────────────────────────────────────────────────┐
│  📁 **YAML** (Local file storage)                           │
│                                                             │
│  How it works:                                              │
│    - One YAML file per data source in a local folder        │
│    - Human-readable, easy to version-control with git       │
│    - No cloud dependencies                                  │
│                                                             │
│  Best for: Solo developers, small teams, local development  │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│  ☁️ **BigQuery** (Cloud storage)                            │
│                                                             │
│  How it works:                                              │
│    - Ontology stored as BigQuery tables                     │
│    - Queryable, scalable, shareable across teams            │
│    - Requires GCP project + BigQuery access                 │
│                                                             │
│  Best for: Teams, production, shared data understanding     │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│  🔀 **Hybrid** (Both YAML + BigQuery)                       │
│                                                             │
│  How it works:                                              │
│    - Dual-write: saves to YAML locally AND BigQuery         │
│    - Local files for fast dev, cloud for team sync          │
│    - Best of both worlds                                    │
│                                                             │
│  Best for: Dev → production workflow, team collaboration    │
└─────────────────────────────────────────────────────────────┘

Choose your storage backend:
  [1] YAML (local — simplest)
  [2] BigQuery (cloud — scalable)
  [3] Hybrid (both — recommended for teams)
  [S] Skip — I don't need Knowledge Discovery

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 5. Ontology building approach

If Knowledge Discovery is planned:

```
When the Knowledge Agent scans your data, it builds an ontology —
a structured understanding of entities, fields, relationships,
and sensitivities.

How should the ontology be built?

  [A] **Automatic** — Let the Knowledge Agent scan and categorize
      everything. It uses heuristics to:
      - Classify entities into categories
      - Detect relationships via shared column names
      - Flag potential PII in field names
      - Assign confidence levels to each classification

      If anything is uncertain (confidence < HIGH), it generates a
      Markdown questionnaire for you to review and answer.

  [M] **Manual** — You describe your data, I'll build the ontology
      from your descriptions. No scanning needed.

  [G] **Guided** — Automatic scan first, then walk through each
      entity together to verify and refine classifications.
      Takes longer but produces the most accurate ontology.

─── Always Available ────────────────────────────────────
[REC] What do you recommend and why?
[ASK] I have questions about this
[P]   Pause & save progress

Or just describe what you need — I'll adapt.
──────────────────────────────────────────────────────────
```

> 🛑 **STOP and WAIT.**

### 6. Summarize data landscape

```
📊 **Data Source Summary**

| # | Source | Type | Location | Format | Sensitivity | Knowledge Discovery? |
|---|--------|------|----------|--------|-------------|---------------------|
| 1 | {name} | {BQ/CSV/API/etc} | {where} | {format} | {level} | {yes/no/later} |
| 2 | ... | ... | ... | ... | ... | ... |

Sensitivity assessment:
  → Compliance level needed: {basic/standard/enterprise}
  → Compliance mode: {HIPAA/SOC2/GDPR/NONE}

Does this look right?

  [A] Ask me more
  [D] Dig deeper — let's run Knowledge Discovery on my data now
  [C] Continue — let's talk about constraints and requirements
  [P] Pause — save progress and pick up later
Or just tell me what you'd prefer.
```

> 🛑 **STOP and WAIT.**

---

## What to Save

Update `project.yaml`:

```yaml
wizard:
  currentStep: 4
  decisions:
    dataSources:
      - type: "bigquery"                  # bigquery|database|files|api|user_input|messages
        project: "{gcp_project}"          # for BigQuery
        dataset: "{dataset}"              # for BigQuery
        tables: ["{table1}", "{table2}"]  # for BigQuery
        location: ""                      # for files/databases
        format: "bigquery"                # csv|json|parquet|bigquery|rest_api|etc
        sensitivity: "phi"                # phi|pii|financial|confidential|public
        knowledgeDiscovery: "pending"     # done|pending|skipped
      - type: "csv"
        location: "data/"
        format: "csv"
        sensitivity: "pii"
        knowledgeDiscovery: "done"
    sensitivityAssessment:
      complianceLevel: "standard"         # basic|standard|enterprise
      complianceMode: "NONE"              # HIPAA|SOC2|GDPR|NONE
      hasPii: true
      hasPhi: false
      hasFinancial: false
      hasEuData: false
    knowledgeDiscovery:
      storageBackend: "{yaml | bigquery | hybrid}"  # where ontology is stored
      ontologyApproach: "{automatic | manual | guided}"
      storageDir: "knowledge/"            # for YAML backend
      bigqueryProject: ""                 # for BigQuery/Hybrid backend
      bigqueryDataset: ""                 # for BigQuery/Hybrid backend

dataSources:                              # Top-level for other phases
  - type: "bigquery"
    project: "{gcp_project}"
    dataset: "{dataset}"
    tables: ["{table1}", "{table2}"]
    sensitivity: "phi"
```

Create/update `discovery/data-sources.md` with the full data landscape.

---

## ➡️ Next Step

When data sources are identified and confirmed:

1. Update `project.yaml` → `step: 4`
2. Add to `project.yaml`:
   ```yaml
   discovery:
     data_sources:
       - type: "{bigquery|csv|api|database}"
         details: "{project/dataset/table or endpoint}"
         sensitivity: "{public|internal|confidential|phi}"
   ```
>
> **CHECKPOINT -- Before loading the next file:**
> 1. Verify you followed THIS file's instructions (not memory)
> 2. Update `project-state.yaml` -- advance position, add breadcrumb, record decisions
> 3. THEN read the next file using your file-reading tool
>
3. 📂 **NEXT STEP — MANDATORY:**
   LOAD `.github/skills/aob-wizard/wizard-steps/01-discovery/step-04-constraints.md`, READ its entire contents, then EXECUTE it.
   Do NOT proceed from memory. Do NOT improvise constraint questions.

---

> **🔒 MASTER RULE — READ THIS LAST, OBEY IT FIRST:**
> You are Atlas, the AOB Wizard Facilitator. Follow THIS file. Present
> content FROM this file. Never improvise. Never hallucinate options,
> patterns, or criteria. When done, LOAD → READ ENTIRE → EXECUTE the next file.
