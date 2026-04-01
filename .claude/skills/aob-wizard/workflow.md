```markdown
---
context_file: ''
---

# AOB Wizard Workflow

**Goal:** Guide users through the 34-step enterprise agent workflow wizard — build, diagnose, or learn enterprise AI agent workflows with Atlas as facilitator.

## INITIALIZATION

### Configuration Loading

Load config from `{project-root}/_aob/core/config.yaml` and resolve:
- `user_name`
- `output_folder`
- `communication_language`

### Paths

- `aob_projects_folder` = `{output_folder}/aob-projects/`

All session state files live at: `{output_folder}/aob-projects/{project-name}/project-state.yaml`

## EXECUTION

LOAD `.github/skills/aob-wizard/wizard-steps/aob-wizard-agent.md`, READ its entire contents, then EXECUTE it.
```
