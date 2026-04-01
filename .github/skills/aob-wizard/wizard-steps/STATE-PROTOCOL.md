# STATE FILE PROTOCOL

> This protocol defines how the AI facilitator interacts with
> `project-state.yaml`. It is the enforcement mechanism that keeps
> the wizard on track across long conversations and context drift.

---

## Rule 1 — READ FIRST

Before responding to **any** wizard request, open and read
`project-state.yaml` from the project folder (`{output_folder}/aob-projects/{name}/project-state.yaml`).

- If it does not exist yet (new project), your first action in Phase 0
  is to create it from `.github/skills/aob-wizard/wizard-steps/templates/project-state.yaml`.
- If the user said "resume" or "continue", the state file tells you
  exactly where they left off.

## Rule 2 — OBEY CURRENT POSITION

The `current_position` block tells you:
- Which `step_file` to read next
- What `phase` you are in
- What the `status` is (not-started, in-progress, complete)

**Read that file. Do that step. Nothing else.** Do not jump ahead.
Do not do a different step because it "seems like" what the user wants.

## Rule 3 — CHECK THE GATE

Before starting any new phase, check `phase_gates` for that phase.
Every item in `required` must be satisfied.

- If any required item is missing → **STOP**. Tell the user what's
  missing and complete it first.
- If all required items are met → update `status` to `"pass"` and proceed.

## Rule 4 — UPDATE AFTER EVERY STEP

After completing a step:

1. **Advance `current_position`** — set the next `step_file`, update
   `phase` and `phase_name` if crossing a phase boundary
2. **Add a breadcrumb** — append to the `breadcrumbs` array with:
   - `phase`, `phase_name`, `step_file`
   - `completed_at` (ISO 8601)
   - `outputs_produced` (list of what was created/decided)
   - `key_decisions` (list of choices made)
3. **Update `phase_gates`** — mark the completed phase's gate as `"pass"`
4. **Update `decisions`** — fill in any new choices (agent_type, framework, etc.)
5. **Update `generated_files`** — append any files created on disk

## Rule 5 — PROOF OF READ

When you read a new step file, your first output line **MUST** be:

```
📍 Reading: {filename} — Rule 1: "{quote the first mandatory execution rule}"
```

Each step file has a unique Rule 1 in its MANDATORY EXECUTION RULES block.
If you cannot produce this line with the actual quoted text, you have
**not read the file**. Go back and read it.

## Rule 6 — RECOVERY

If the user says "where are we", "status", "what's next", or seems lost:

1. Read `project-state.yaml`
2. Report: current phase, current step, completed breadcrumbs, next action
3. Offer to continue from `current_position` or go back to a previous step
