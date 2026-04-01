# CVS AOB Wizard Lite — Claude Code Instructions

This is a lite distribution containing the AOB enterprise agent workflow wizard and AOB builder skills.

Skills are in `.github/skills/` and `.claude/skills/`. Each skill has a `SKILL.md` entry point.

## AOB Wizard

When the user asks to run the AOB wizard, build an enterprise agent workflow, talk to Atlas, or diagnose an existing agent workflow:

LOAD `.github/skills/aob-wizard/SKILL.md`, READ its entire contents, then EXECUTE it.

## Builder Skills

Available builder skills (load via `.github/skills/{skill-name}/SKILL.md`):

- **aob-agent-builder** — Build, edit, or validate an Agent Skill through conversational discovery
- **aob-workflow-builder** — Build workflows and skills through conversational discovery
- **aob-builder-setup** — Set up AOB Builder module in a project
- **aob-init** — Initialize AOB project configuration

## Config

Project config lives at `_aob/core/config.yaml`. Skills read `user_name`, `output_folder`, and `communication_language` from this file.
