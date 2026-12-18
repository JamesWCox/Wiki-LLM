---
name: Wiki-LLM Init
description: Initialize this Wiki-LLM repository's canonical structure and seed files. Use on first setup or when asked to bootstrap/reconcile raw/wiki/outputs layout and wiki/index.md + wiki/log.md.
metadata:
  opencode/autoinvoke: false
---

# Wiki-LLM Init

Use this skill to bootstrap the Wiki-LLM project safely and idempotently. `UNIVERSAL.md` is the project's source of truth; `references/canonical-structure.md` is the implementation checklist derived from it.

## Goals

- Create the canonical directory structure without destroying existing content.
- Seed required wiki files (`wiki/index.md`, `wiki/log.md`) only when missing.
- Detect residual convention drift (`UNIVERSAL.md`, `README.md`, `makefile`) and propose minimal follow-ups.
- Leave a clear init report (created/skipped/conflicts/next actions).

## Workflow

### 1) Inspect current state (read-only first)

- Read: `UNIVERSAL.md` (canonical instructions), `README.md`, `makefile`.
- List top-level files/folders and check for:
  - Canonical: `raw/`, `wiki/`, `wiki/index.md`, `wiki/log.md`, `wiki/sources/`, `wiki/concepts/`, `wiki/topics/`, `outputs/`
  - Legacy: `output/`, `output/_index.md`, root `_index.md`
- Identify whether this is a fresh init or a partial/reconcile run.

### 2) Confirm canonical plan

- Use `UNIVERSAL.md` as the source of truth; use `references/canonical-structure.md` as the checklist.
- If the user asked for a different layout, follow the user but still report deviations from the canonical layout.
- If `UNIVERSAL.md` itself contains legacy paths, report them rather than silently choosing an alternative.
- Do not delete or modify files in `raw/`.

### 3) Create missing structure (idempotent)

Create only missing directories:

```bash
mkdir -p raw wiki wiki/sources wiki/concepts wiki/topics outputs
```

Rules:
- Never overwrite existing files.
- Never move or delete user content automatically unless the user explicitly asked.
- If `output/` exists (singular), do not delete it. Prefer migrating/copying contents into `outputs/` only with explicit confirmation; otherwise report it as a conflict.

### 4) Seed required files (only if missing)

- If `wiki/index.md` is missing, create it using the template in `references/canonical-structure.md`.
- If `wiki/log.md` is missing, create it using the template in `references/canonical-structure.md`.
- If `wiki/index.md` exists, keep it as-is; only suggest normalization.

When creating `wiki/log.md`, set the date to today's date and include the actual files created.

### 5) Reconcile legacy files (report-first, then minimal fixes)

Check and report:

- Residual convention drift such as legacy `output/`, `output/_index.md`, root `_index.md`, or missing `wiki/sources/`.
- `README.md` examples that do not match `UNIVERSAL.md`.
- `makefile` targets that do not match the installed skills (especially `setup`).

Only make doc/config edits when the user asked for reconciliation. Default behavior for this skill is: initialize structure + report conflicts.

### 6) Verify

- Show the resulting tree for the key paths (`raw`, `wiki`, `outputs`, `docs`, `.opencode/skills`).
- Confirm `wiki/index.md` and `wiki/log.md` exist.
- Summarize:
  - Created
  - Skipped (already existed)
  - Conflicts detected
  - Recommended next edits (small, specific)

## Output format (when reporting back)

Use a short report with these sections:

- `Initialized`: paths/files created
- `Skipped`: existing paths/files left untouched
- `Conflicts`: file + conflicting convention + recommended canonical choice
- `Next`: 2-5 concrete follow-up actions

## Guardrails

- Treat `raw/` as immutable.
- Prefer additive, reversible changes.
- Preserve unrelated project files and settings.
- If a convention choice is ambiguous and materially affects file moves/renames, ask before changing existing content.
