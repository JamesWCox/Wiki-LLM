# Wiki-LLM update workflow reference

Use this reference when updating the wiki with data added or changed since the last update or initialization.

## Baseline (what "since prior update" means)

Determine the baseline in this order:

1. **`wiki/log.md`** (preferred): find the most recent `Init` or `Update` entry and use its date/time/context.
2. **`wiki/index.md` / `wiki/sources/`**: if no useful log entry exists, treat sources already listed as "known" and only ingest raw files not represented.
3. **No wiki state**: if `wiki/index.md` or `wiki/log.md` is missing, run/init with `@wiki-init` first (or create the missing structure before updating).

Be explicit in the report about which baseline was used.

## Detect new/changed data

Primary source of truth for ingestible data is `raw/`.

- List files under `raw/` recursively (ignore `.DS_Store` and hidden junk files).
- Compare against:
  - `wiki/index.md` source/page entries
  - files referenced in `sources:` frontmatter under `wiki/`
  - `wiki/sources/*` pages
- Classify each raw file as:
  - **New**: not represented in wiki
  - **Changed**: represented but modified since baseline (use file mtime and/or content diff if needed)
  - **Already ingested**: represented and no change detected
  - **Unclear**: cannot determine confidently (report it)

If there are no new/changed files, do not create churn; append no log entry unless the user asked for a status/audit entry.

## Per-source ingest/update steps (from UNIVERSAL.md)

For each new or changed source:

1. Read the source document in `raw/` (never modify it).
2. Identify key takeaways, concepts, entities, and relationships.
3. Create or update `wiki/sources/<source-name>.md`.
4. Create or update relevant `wiki/concepts/` and/or `wiki/topics/` pages.
5. Add `[[wikilinks]]` for related pages and source references.
6. Update `wiki/index.md` (add new pages, refresh summaries/dates).
7. Append an entry to `wiki/log.md`.

## Page conventions

- Filenames: kebab-case.
- Cross-references: `[[wikilinks]]`.
- Cite raw source paths in frontmatter `sources:` and in a `## Sources` section when useful.
- Prefer canonical frontmatter:

```yaml
---
title: Page Title
type: concept | entity | source-summary | comparison
sources:
  - raw/path/to/source.md
related:
  - "[[related-page]]"
created: YYYY-MM-DD
updated: YYYY-MM-DD
confidence: high | medium | low
---
```

Optional compatible fields: `tags`, `last_updated`.

## `wiki/log.md` entry template (append)

```md
## YYYY-MM-DD - Update
- Action: Updated wiki from new/changed raw sources
- Baseline: <last init/update entry or other method>
- New sources:
  - raw/...
- Changed sources:
  - raw/...
- Pages created:
  - wiki/...
- Pages updated:
  - wiki/...
- Notes:
  - ...
```

## Guardrails

- Never modify files in `raw/`.
- Preserve existing wiki content; make targeted edits.
- Do not delete pages automatically; mark/flag stale content in the report.
- If legacy conventions are detected (`output/`, `_index.md`, `output/_index.md`), follow the canonical structure in `UNIVERSAL.md` / `wiki-init/references/canonical-structure.md` and report the drift.
- Ask before destructive moves/renames or large reconciliations not requested by the user.
