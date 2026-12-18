---
name: Wiki-LLM Lint
description: Lint the wiki for formatting, broken references, stale content, and index/log consistency. Use when asked to audit wiki health, check freshness, or find missing/stale links and metadata.
metadata:
  opencode/autoinvoke: false
---

# Wiki-LLM Lint

Use this skill to audit the wiki's health. Focus on formatting, required page elements, references, freshness/staleness, and consistency across `raw/`, `wiki/`, `wiki/index.md`, `wiki/log.md`, and `outputs/`.

## Goals

- Find broken or missing references (wikilinks, source paths, index entries).
- Detect formatting/frontmatter issues and missing required page elements.
- Flag stale content (new raw sources not ingested, updated sources not reflected, stale log/index).
- Produce a clear, actionable report in `outputs/`.

## Workflow

### 1) Preflight

- Read `references/lint-checklist.md`.
- Read `UNIVERSAL.md` and `.opencode/skills/wiki-init/references/canonical-structure.md` for canonical conventions.
- Inspect `README.md` / `makefile` only to report residual drift against `UNIVERSAL.md` (do not rewrite unless asked).

If the wiki is not initialized, report that as a finding and recommend `@wiki-init`.

### 2) Scan the workspace

Collect:
- `raw/` files (source of truth; never modify)
- `wiki/` markdown pages
- `wiki/index.md`, `wiki/log.md`
- presence of `outputs/` vs legacy `output/`
- presence of legacy `output/_index.md` and root `_index.md`

Use shell/search tools for fast inventory (file lists, grep for frontmatter/wikilinks/TODO markers). Read files selectively when a finding needs confirmation.

### 3) Run lint checks

Check categories from `references/lint-checklist.md`:
- Structure/conventions
- Formatting/frontmatter and required page elements
- References/links/wikilinks
- Freshness/staleness
- Index/log consistency

Be evidence-based. For each issue, include the file path and a concrete recommendation.

### 4) Classify severity

Use `High` / `Medium` / `Low` (see reference). Prefer fewer, high-signal findings over noisy speculation.

### 5) Write reports

- Create `outputs/` if missing.
- Save the dated report to `outputs/lint-YYYY-MM-DD.md` using the template in `references/lint-checklist.md`.
- If a same-day dated report exists, do not overwrite silently; use `outputs/lint-YYYY-MM-DD-HHMM.md` instead.
- Update `outputs/health-check.md` with the latest findings summary so the rolling health file never lags the newest lint run.

### 6) Respond

Return a short summary:
- Report path(s)
- Counts by severity
- Top 3-5 issues
- Suggested next commands/skills (`@wiki-init`, `@wiki-update`, or targeted manual fixes)

## Guardrails

- Never modify files in `raw/`.
- Default to report-only. Do not auto-fix wiki pages/docs unless the user explicitly asks for fixes.
- If asked to fix, make minimal, reversible edits and rerun lint.
- Treat `wiki/index.md`, `wiki/sources/`, and `outputs/` as canonical; flag `output/`, `output/_index.md`, and root `_index.md` as convention drift.
- When staleness is ambiguous (e.g., source changed but page still accurate), label it as "needs review" rather than asserting incorrectness.
