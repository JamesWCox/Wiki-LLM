---
name: Wiki-LLM Update
description: Update the wiki from raw/ sources added or changed since the last init/update. Use when asked to ingest new data, refresh wiki pages, or sync wiki with recent raw/ additions.
metadata:
  opencode/autoinvoke: false
---

# Wiki-LLM Update

Use this skill to incrementally update the wiki from `raw/` data added or changed since the prior update (or initialization). This is an additive workflow: read new source material, update wiki pages, and record the operation.

## Goals

- Detect which `raw/` files are new or changed since the last wiki update/init.
- Ingest/update source summaries and related concept/topic pages.
- Keep `wiki/index.md` and `wiki/log.md` in sync.
- Avoid churn when nothing changed.

## Workflow

### 1) Preflight (read-only)

- Read `UNIVERSAL.md` for canonical conventions.
- Read `wiki/index.md` and `wiki/log.md` if they exist.
- Read `references/update-workflow.md` (this skill) for baseline and classification rules.
- If the wiki structure is missing, recommend/run `@wiki-init` first.

### 2) Find the baseline

Determine "since prior update/init" using:
1. Latest `Init`/`Update` entry in `wiki/log.md` (preferred)
2. Existing source references in `wiki/index.md` / wiki frontmatter
3. If ambiguous, state the assumption in the report

### 3) Scan `raw/` for new or changed data

- Inventory `raw/` recursively.
- Ignore `.DS_Store` and other OS junk files.
- Classify files as `New`, `Changed`, `Already ingested`, or `Unclear`.
- If there are no `New` or `Changed` files, report "No wiki update needed" and stop (no log spam).

### 4) Ingest/update content (for each new/changed source)

For each source file:
- Read the source in `raw/` (never modify `raw/`).
- Create/update `wiki/sources/<source-name>.md` with a summary and key takeaways.
- Create/update relevant `wiki/concepts/` and/or `wiki/topics/` pages.
- Add/update `[[wikilinks]]` and `sources:` frontmatter references.
- Preserve existing useful content; make targeted edits.

Use the canonical page format from `references/update-workflow.md` (compatible with `UNIVERSAL.md`).

### 5) Update catalogs and log

- Update `wiki/index.md` to reflect created/updated pages (and dates/summaries).
- Append a new `## YYYY-MM-DD - Update` entry to `wiki/log.md` including:
  - baseline used
  - new/changed source files
  - pages created/updated
  - notes/open questions

Only append a log entry if you actually changed wiki content (or the user explicitly asked for an audit entry).

### 6) Verify and report

Check:
- New/changed raw sources are represented in `wiki/sources/` or cited by updated pages
- `wiki/index.md` links/entries match actual files
- `wiki/log.md` has the new update entry (if changes were made)

Report back with:
- `Baseline`: how "since prior update" was determined
- `New/Changed Sources`: file list
- `Pages Created/Updated`: file list
- `Skipped`: already-ingested/unchanged items
- `Open Questions`: ambiguities or follow-ups

## Guardrails

- Never modify files in `raw/`.
- Prefer additive, reversible edits.
- Don't delete or rename existing wiki pages unless the user asked.
- If a source is large, summarize it in chunks but keep citations to the raw path.
- If conventions conflict, follow the canonical layout from `@wiki-init` (`wiki/index.md`, `wiki/log.md`, `outputs/`).