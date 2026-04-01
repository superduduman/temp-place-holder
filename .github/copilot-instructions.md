# GitHub Copilot — CVS AOB Wizard Lite

This is a lite distribution containing the AOB enterprise agent workflow wizard and AOB builder skills.

Skills live in `.github/skills/`.

## AOB Wizard

To run the AOB enterprise agent workflow wizard:
LOAD `.github/skills/aob-wizard/SKILL.md`, READ its entire contents, then EXECUTE it.

## Builder Skills

Available builder skills (load via `.github/skills/{skill-name}/SKILL.md`):

- **aob-agent-builder** — Build, edit, or validate an Agent Skill through conversational discovery
- **aob-workflow-builder** — Build workflows and skills through conversational discovery
- **aob-builder-setup** — Set up AOB Builder module in a project
- **aob-init** — Initialize AOB project configuration

## Config

AOB config: `_aob/core/config.yaml` — contains `user_name`, `output_folder`, `communication_language`.
