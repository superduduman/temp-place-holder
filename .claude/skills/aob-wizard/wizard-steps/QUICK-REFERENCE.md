# AOB Wizard — Quick Reference Card

> **For humans.** Keep this open during wizard sessions.

---

## How to Use the Wizard

1. Open your project in **VS Code** or **Claude Code**
2. Invoke the wizard:
   - **VS Code Copilot:** type `@aob-wizard` in chat, or describe what you want to build
   - **Claude Code:** start a new conversation and say "run the AOB wizard" — `CLAUDE.md` at project root loads it automatically
3. The AI should find (or create) `project-state.yaml` in your `_aob-output/aob-projects/` folder
4. Follow the guided phases — the AI asks questions, you decide
5. Run **validation** anytime to check progress (see below)

---

## Running Validation

### VS Code / Cursor (Task Runner)

`Ctrl+Shift+P` ? `Tasks: Run Task` ? pick one:

| Task                        | What it does                          |
|-----------------------------|---------------------------------------|
| AOB: Validate Current Phase | Checks the phase you're on            |
| AOB: Validate All Phases    | Checks every phase for completeness   |
| AOB: Project Status         | Shows a summary of your project state |

### Terminal (manual)

**Windows (PowerShell):**
```powershell
.\.github\skills\aob-wizard\wizard-steps\scripts\validate.ps1                    # current phase
.\.github\skills\aob-wizard\wizard-steps\scripts\validate.ps1 -Phase 3           # specific phase
.\.github\skills\aob-wizard\wizard-steps\scripts\validate.ps1 -All               # all phases
.\.github\skills\aob-wizard\wizard-steps\scripts\validate.ps1 -Status            # summary only
```

**Mac / Linux (bash):**
```bash
bash .github/skills/aob-wizard/wizard-steps/scripts/validate.sh                  # current phase
bash .github/skills/aob-wizard/wizard-steps/scripts/validate.sh --phase 3        # specific phase
bash .github/skills/aob-wizard/wizard-steps/scripts/validate.sh --all            # all phases
bash .github/skills/aob-wizard/wizard-steps/scripts/validate.sh --status         # summary only
```

---

## Red Flags — Stop the AI If You See These

| Red Flag | What's Wrong |
|----------|--------------|
| AI skips the `READING:` proof line | It didn't read the step file — tell it to read the file |
| AI asks questions from a future phase | It jumped ahead — tell it to check `project-state.yaml` |
| AI says "I'll generate that now" but doesn't | Rule 8 violation — tell it: "You said you'd generate it. Do it now." |
| AI produces output that doesn't match the step file | It's improvising — tell it to re-read the current step file |
| `project-state.yaml` hasn't been updated | It forgot state tracking — tell it to update the state file |

---

## Recovery Commands

Copy-paste these into the AI chat when things go wrong:

**"You're off track":**
```
STOP. Read project-state.yaml and tell me what current_position says.
Then read that step file and follow its instructions.
```

**"You skipped the state file":**
```
You forgot to update project-state.yaml. Read it now, update current_position
and add a breadcrumb for what you just completed, then continue.
```

**"You're improvising":**
```
You are not following the step file. Re-read the current step file
(check project-state.yaml for the filename) and start over from where
the step file says to begin.
```

**"Start fresh":**
```
Read project-state.yaml. Read the breadcrumbs to understand what's been done.
Then load the step file listed in current_position and resume from there.
```

---

## Key Files

| File | Purpose |
|------|---------|
| `_aob-output/aob-projects/{name}/project-state.yaml` | AI's external memory — position, decisions, breadcrumbs |
| `_aob-output/aob-projects/{name}/project.yaml` | Project configuration (backup state) |
| `.github/skills/aob-wizard/wizard-steps/STATE-PROTOCOL.md` | Rules for how AI uses the state file |
| `.github/skills/aob-wizard/wizard-steps/WIZARD-START.md` | Wizard entry point |
| `.github/skills/aob-wizard/wizard-steps/wizard-facilitator.md` | AI behavioral rules |
| `CLAUDE.md` | Claude Code bootstrap (project root) |
| `.github/agents/aob-wizard.md` | VS Code Copilot agent registration |
| `.github/copilot-instructions.md` | VS Code Copilot system prompt |

---

## Phase Checklist

| Phase | Name | Key Output |
|-------|------|------------|
| 0 | Project Setup | `project.yaml` + `project-state.yaml` |
| 1 | Discovery | Requirements, data sources, constraints |
| 2 | Architecture | Agent type, workflow pattern |
| 3 | Technical Design | Framework, LLM provider, tools |
| 4 | Prompt Engineering | System prompt, prompt quality score |
| 5 | Code Generation | Python files, requirements.txt |
| 6 | Review | Expert review reports |
| 7 | Documentation | README, user docs |
| 8 | Testing | Test files, security checks |
| 9 | Deployment | Dockerfile, deploy configs, HANDOFF.md |
