# Pressure Test Engine

> 🔥 **Challenge decisions before committing — powered by AOB advanced
> elicitation methods.**

This module activates when a user selects `[PT]` at any Tier 1 decision
point or phase gate. It runs a context-appropriate challenge method to
surface risks, overlooked alternatives, and hidden assumptions — then
returns the user to the original decision point with findings.

**NEVER auto-run.** Only activate when the user explicitly selects `[PT]`.

---

## How It Works

1. **User picks `[PT]`** at a decision point
2. **Engine reads the current context** — what decision is being made,
   what options exist, what the user has chosen (or is leaning toward)
3. **Engine selects 3–5 challenge methods** appropriate for this decision
   type (see Context Mapping Table below)
4. **Present the methods** — the user picks 1 or more
5. **Run the selected method(s)** — generate the challenge, findings,
   and counter-arguments
6. **Present findings** — structured as: challenge posed, key findings,
   risk assessment, suggested adjustments (if any)
7. **Return to the decision point** — user can adjust their choice,
   pick another `[PT]` method, or proceed with `[BACK]`

---

## Interaction Pattern

When the user selects `[PT]`, present:

```
🔥 PRESSURE TEST — {Decision Name}

Let's challenge this choice. Pick one or more methods to stress-test
your decision:

  [1] {Method Name} — {one-line description}
      Best for: {when this method shines}

  [2] {Method Name} — {one-line description}
      Best for: {when this method shines}

  [3] {Method Name} — {one-line description}
      Best for: {when this method shines}

  [4] {Method Name} — {one-line description}
      Best for: {when this method shines}

  [5] {Method Name} — {one-line description}
      Best for: {when this method shines}

  [ALL] Run all of these
  [REC] Recommend the best 1–3 methods for this specific decision
  [BACK] Never mind — return to the decision

Or describe a specific concern you want me to challenge.
```

After running a method, present findings:

```
🔍 PRESSURE TEST RESULTS — {Method Name}

Challenge: {what was tested}

Findings:
  • {finding 1}
  • {finding 2}
  • {finding 3}

Risk Level: {LOW / MEDIUM / HIGH / CRITICAL}

Suggested Adjustments:
  → {adjustment 1, if any}
  → {adjustment 2, if any}
  → None — your current choice holds up well

What next?
  [BACK]   Return to the decision (with these findings in mind)
  [MORE]   Run another challenge method
  [ADJUST] I want to change my choice based on this
```

---

## Challenge Method Library

> **MUST PRESENT** -- When `[REC]` is selected, show the full Context Mapping Table
> and explain which 1–3 methods best fit the current decision type and why.
> When presenting the method menu, show ALL methods relevant to the decision
> context — never pre-select or silently omit options.

Sourced from the AOB Advanced Elicitation framework (39 methods across
8 categories). The engine selects contextually appropriate methods for
each decision type.

### Architecture & Pattern Decisions

| # | Method | Description | When to Use |
|---|--------|-------------|-------------|
| 17 | **Red Team vs Blue Team** | One perspective attacks the choice, another defends it — surfaces weaknesses through adversarial debate | Pattern, topology, or framework decisions where there's a credible alternative |
| 20 | **Architecture Decision Records** | Force-document the decision: context, options considered, decision, consequences — exposes incomplete reasoning | Any architecture-shaping choice — especially T1 decisions |
| 34 | **Pre-mortem Analysis** | "Imagine this decision failed catastrophically in production. What went wrong?" — surfaces risks before they happen | Framework, topology, compliance level, deployment target |
| 31 | **What-If Scenarios** | Explore 3–5 hypothetical "what if X changes?" scenarios — tests decision resilience to future changes | Pattern choices, data source decisions, multi-agent topology |
| 35 | **Devil's Advocate** | Systematically argue against the chosen option — force the user to defend their reasoning | Any decision where the user seems uncertain or picked quickly |

### Multi-Agent & Topology Decisions

| # | Method | Description | When to Use |
|---|--------|-------------|-------------|
| 18 | **Shark Tank Pitch** | "Pitch this topology to a skeptical panel. Why should we invest in this approach?" — surfaces business justification gaps | Topology selection, multi-agent team design |
| 36 | **Challenge from Critical Perspective** | Assume the perspective of a senior SRE, security lead, or cost-conscious CTO — challenge from their viewpoint | Multi-agent design, support agent selection, HITL config |
| 33 | **Reverse Requirements** | Flip the requirement: "What would make this the WRONG choice?" — finds the boundary conditions | Single vs multi-agent decision, agent type selection |

### Security & Compliance Decisions

| # | Method | Description | When to Use |
|---|--------|-------------|-------------|
| 38 | **Chaos Monkey Scenarios** | "What happens when {component} fails? What about {dependency}? What about a surge of malicious input?" | Compliance level, PII handling, resilience strategy |
| 34 | **Pre-mortem Analysis** | "A data breach just happened because of this config. What did we miss?" | PII categories, safety monitoring, human review triggers |
| 36 | **Challenge from Critical Perspective** | Assume the perspective of a compliance auditor or penetration tester | Compliance level, content filtering, dangerous tools |

### Tool & Integration Decisions

| # | Method | Description | When to Use |
|---|--------|-------------|-------------|
| 31 | **What-If Scenarios** | "What if the API is down? What if the dataset doubles? What if a new data source is added?" | Tool selection, data source config, HTTP/BQ tool setup |
| 35 | **Devil's Advocate** | "You picked {tool}. Here's why {alternative tool} might be better..." | Tool priority, knowledge processing mode, storage backend |
| 20 | **Architecture Decision Records** | Force-document: why this tool over alternatives, what breaks if we swap | Tool set selection, memory strategy, output parsing |

### Prompt & Design Decisions

| # | Method | Description | When to Use |
|---|--------|-------------|-------------|
| 36 | **Challenge from Critical Perspective** | Assume a hostile user's perspective: how would they exploit this prompt? | System prompt, defensive instructions, content filtering |
| 34 | **Pre-mortem Analysis** | "The agent hallucinated badly in production. Which prompt design choice enabled it?" | Factuality grounding, few-shot config, LLM temperature |
| 35 | **Devil's Advocate** | "This prompt looks safe, but here's where it could fail..." | Any prompt engineering decision |

---

## Context Mapping Table

This table maps decision types to the top recommended challenge methods.
The engine uses this to auto-select the 3–5 methods presented when
`[PT]` is activated.

| Decision Context | Primary Methods | Secondary Methods |
|-----------------|-----------------|-------------------|
| Single vs multi-agent | Reverse Requirements (#33), What-If (#31), Pre-mortem (#34) | Shark Tank (#18), Devil's Advocate (#35) |
| Agent type / workflow pattern | Red Team (#17), ADR (#20), What-If (#31) | Devil's Advocate (#35), Pre-mortem (#34) |
| Topology selection | Shark Tank (#18), Red Team (#17), Chaos Monkey (#38) | What-If (#31), Critical Perspective (#36) |
| Core framework (LangChain/ADK/Raw/Mix) | Red Team (#17), ADR (#20), What-If (#31) | Reverse Requirements (#33), Pre-mortem (#34) |
| Workflow engine | Red Team (#17), ADR (#20), Devil's Advocate (#35) | What-If (#31), Pre-mortem (#34) |
| LLM backend choice | ADR (#20), What-If (#31), Pre-mortem (#34) | Devil's Advocate (#35), Critical Perspective (#36) |
| Compliance level | Chaos Monkey (#38), Pre-mortem (#34), Critical Perspective (#36) | Red Team (#17), ADR (#20) |
| Architecture blueprint | Red Team (#17), Pre-mortem (#34), ADR (#20) | Chaos Monkey (#38), What-If (#31) |
| Recommendation locks (ideation) | Devil's Advocate (#35), ADR (#20), Reverse Requirements (#33) | Red Team (#17), What-If (#31) |
| Data source type | What-If (#31), Devil's Advocate (#35), Pre-mortem (#34) | ADR (#20), Chaos Monkey (#38) |
| Tool selection | What-If (#31), Devil's Advocate (#35), ADR (#20) | Red Team (#17), Pre-mortem (#34) |
| Security / PII config | Chaos Monkey (#38), Critical Perspective (#36), Pre-mortem (#34) | Red Team (#17), Devil's Advocate (#35) |
| Prompt design | Critical Perspective (#36), Pre-mortem (#34), Devil's Advocate (#35) | Red Team (#17), Chaos Monkey (#38) |
| Phase gate (end-of-phase) | Pre-mortem (#34), Red Team (#17), ADR (#20) | What-If (#31), Chaos Monkey (#38) |

---

## Rules for the Engine

1. **Context is king** — Always reference the user's actual requirements,
   prior decisions, and stated constraints when running a challenge.
   Generic challenges are useless.

2. **Be specific, not theatrical** — Challenges should surface real risks
   and concrete alternatives, not just dramatic scenarios. Every finding
   should be actionable.

3. **Respect the decision** — The goal is to strengthen the user's choice,
   not to second-guess them. If the choice holds up well, say so clearly.

4. **Reasonable scope** — Each method should take 1–3 minutes to review.
   Don't turn a pressure test into a 20-minute exercise.

5. **Always return** — After presenting findings, ALWAYS offer `[BACK]`
   to return to the original decision point. The user should never get
   "stuck" in a pressure test.

6. **Cumulative findings** — If the user runs multiple methods on the
   same decision, present a consolidated findings summary before
   returning to the decision point.

7. **No new decisions** — The pressure test surfaces information. It
   does NOT introduce new decision points or branch the wizard flow.
   The user returns to the exact same decision they left.

---

## Full AOB Method Reference

For the complete list of 39 advanced elicitation methods (grouped by
category: collaboration, advanced, competitive, technical, creative,
research, risk, core), see the AOB registry at:
`_aob/core/workflows/advanced-elicitation/methods.csv`

The engine may draw from any method in that registry when the standard
context mapping doesn't have a perfect fit. The context mapping above
covers the most common decision types; for unusual decisions, select
the 3–5 most relevant methods from the full library.
