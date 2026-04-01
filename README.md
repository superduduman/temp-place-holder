# CVS AOB Wizard — Lite Distribution
<!-- aob-dist-ref: 6174-6f62-76 -->

A standalone package for building, diagnosing, and learning enterprise AI agent workflows using the **AOB (Agent/Orchestrator Builder) Wizard** — a 34-step guided wizard powered by the facilitator persona **Atlas**.

This is a lite extraction from the full [AOB Method](https://github.com/aob-method/AOB-METHOD) workspace, containing only the AOB wizard and the AOB builder skills needed to create and manage agent workflows.

## What's Included

| Component | Location | Purpose |
|-----------|----------|---------|
| AOB Wizard | `.github/skills/aob-wizard/` | 34-step enterprise agent workflow wizard |
| Agent Builder | `.github/skills/aob-agent-builder/` | Build/edit/validate AI agent skills for VS Code, Cursor, and Claude Code |
| Workflow Builder | `.github/skills/aob-workflow-builder/` | Build/validate editor-based AI workflows |
| Builder Setup | `.github/skills/aob-builder-setup/` | Initialize builder module |
| AOB Init | `.github/skills/aob-init/` | Project configuration loader |
| Claude Skills Mirror | `.claude/skills/` | Same builder skills for Claude Code native discovery |
| Copilot Agent Entry | `.github/agents/aob-wizard.md` | VS Code Copilot agent panel integration |
| Config | `_aob/core/config.yaml` | User name, output folder, language settings |

## Prerequisites

- **VS Code** with GitHub Copilot extension, **or**
- **Claude Code** (CLI or VS Code extension)
- An LLM that supports tool use / file operations

## Quick Start

### VS Code (GitHub Copilot)

1. Open this folder as your workspace
2. Copilot auto-loads `.github/copilot-instructions.md`
3. In chat, say: **"Run the AOB wizard"** or select the `aob-wizard` agent from the agent panel
4. Atlas will greet you and guide you through the workflow

### Claude Code

1. Open this folder as your workspace
2. Claude Code auto-loads `CLAUDE.md`
3. Say: **"Run the AOB wizard"** or **"Talk to Atlas"**
4. Atlas will greet you and guide you through the workflow

## Configuration

Edit `_aob/core/config.yaml` to set:

```yaml
user_name: "Your Name"          # How Atlas addresses you
output_folder: "_aob-output"   # Where generated artifacts go
communication_language: "en"    # Language for wizard interactions
```

## Wizard Modes

The AOB wizard supports three modes:

- **New Build** — Full 34-step guided workflow to design and generate an enterprise agent system from scratch
- **Diagnose** — Scan an existing agent workflow repo and assess it against 150 enterprise readiness criteria across 15 categories
- **Learn** — Educational walkthrough of enterprise agent architecture patterns and best practices

## Output

Generated projects land in `_aob-output/aob-projects/`. Each project gets its own subfolder with the complete agent workflow codebase.

## Builder Skills

Beyond the wizard, you can use the builder skills independently to create AI agent skills and workflows that run inside VS Code, Cursor, and Claude Code chat panels:

- **"Create an agent"** — Launches aob-agent-builder to conversationally design an AI agent skill (persona, capabilities, instructions)
- **"Build a workflow"** — Launches aob-workflow-builder to design multi-step AI workflows
- **"Setup aob builder"** — Initializes the builder module in a target project

## License

See the [AOB Method repository](https://github.com/aob-method/AOB-METHOD) for license details.
