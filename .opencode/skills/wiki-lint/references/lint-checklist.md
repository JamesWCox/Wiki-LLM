# Wiki-LLM lint checklist and report template

Use this reference when linting the wiki for formatting, references, freshness, and structural consistency.

## Canonical conventions

- Canonical structure is defined by `UNIVERSAL.md` and `.opencode/skills/wiki-init/references/canonical-structure.md`.
- Canonical paths: `raw/`, `wiki/`, `wiki/index.md`, `wiki/log.md`, `wiki/sources/`, `wiki/concepts/`, `wiki/topics/`, `outputs/`, `outputs/health-check.md`.
- Treat `output/`, `output/_index.md`, and root `_index.md` as legacy/conflicting conventions; report them.
- Never modify files in `raw/`.

## Lint checks

### 1) Structure and conventions

- [ ] `raw/`, `wiki/`, `outputs/` exist (or report missing/not initialized).
- [ ] `wiki/index.md` exists and is used as master catalog.
- [ ] `wiki/log.md` exists and is append-only style.
- [ ] `wiki/sources/` exists (or report missing).
- [ ] Detect legacy/conflicting paths: `output/`, `output/_index.md`, root `_index.md`.
- [ ] Detect residual drift in `README.md` / `makefile` against `UNIVERSAL.md` only as findings; don't rewrite docs unless asked.

### 2) Formatting / frontmatter

For each markdown page under `wiki/` (except `index.md`/`log.md`):

- [ ] Has YAML frontmatter.
- [ ] Required fields present: `title`, `type`, `sources`, `related`, `created`, `updated`, `confidence`.
- [ ] `type` is one of `concept | entity | source-summary | comparison` (or report nonstandard).
- [ ] `confidence` is `high | medium | low` (or report missing/nonstandard).
- [ ] Dates look like `YYYY-MM-DD`.
- [ ] `sources` entries point to existing `raw/` files when applicable.
- [ ] `related` uses `[[wikilinks]]` format.
- [ ] Filename is kebab-case.
- [ ] Has a brief 2–3 sentence summary at the top (required).
- [ ] Has a `## Sources` section at the bottom linking back to `raw/` documents (required when sources are cited).

Optional compatible fields (`tags`, `last_updated`) are allowed but should be normalized only when asked. When both are present, `updated` is canonical.

### 3) References / links

- [ ] Internal `[[wikilinks]]` resolve to an existing wiki page (or are reported as missing targets).
- [ ] Markdown links to local files resolve.
- [ ] `sources:` frontmatter paths exist.
- [ ] `## Sources` section entries reference real files.
- [ ] No orphan pages (no incoming links). Exceptions: `wiki/index.md`, `wiki/log.md`.
- [ ] No missing backlinks where obviously expected (report as suggestion, not always an error).

### 4) Freshness / staleness

- [ ] Raw files not represented by any source-summary/index entry (suggest `@wiki-update`).
- [ ] A cited `raw/` source is newer than the wiki page's `updated` date (flag as potentially stale).
- [ ] `wiki/index.md` reflects pages that exist and recent updates in `wiki/log.md`.
- [ ] `outputs/health-check.md`, if present, reflects the latest lint report.
- [ ] Pages marked `confidence: low` or containing TODO/TBD/stub markers are flagged for follow-up.
- [ ] `wiki/log.md` latest entry date is older than newest relevant raw/wiki changes (flag as stale log).
- [ ] Detect contradictory/duplicate claims only when obvious; otherwise flag for human/agent review.

### 5) Index / log consistency

- [ ] Every wiki content page is listed in `wiki/index.md` (except index/log themselves).
- [ ] Every entry in `wiki/index.md` points to an existing file.
- [ ] `wiki/log.md` contains Init/Update entries for major changes (report missing audit trail).
- [ ] Recent created/updated pages have a corresponding log entry (best-effort check).

## Severity guide

- **High**: broken source/reference path, missing required wiki file (`wiki/index.md`/`wiki/log.md`) when expected, index points to missing page, raw source modified but dependent wiki not updated.
- **Medium**: missing frontmatter/required fields, missing required summary or `## Sources` section, unresolved wikilink, unindexed page, stale log, stale `outputs/health-check.md`.
- **Low**: style/normalization issues, suggested backlinks/tags.

## Report output

Save the dated report to `outputs/lint-YYYY-MM-DD.md` (canonical). Create `outputs/` if missing.

Also update `outputs/health-check.md` with the latest findings summary. If a same-day dated report already exists, create `outputs/lint-YYYY-MM-DD-HHMM.md` instead of overwriting it.

Use this template:

```md
# Wiki-LLM Lint Report

- Date: YYYY-MM-DD
- Scope: <paths scanned>
- Baseline: <log/index/mtime assumptions>
- Health check: outputs/health-check.md updated

## Summary
- High: <n>
- Medium: <n>
- Low: <n>
- Key finding: <one line>

## Structure / Convention Issues
- [High|Medium|Low] `path` — issue. Recommendation.

## Formatting / Frontmatter Issues
- [High|Medium|Low] `path` — issue. Recommendation.

## Reference Issues
- [High|Medium|Low] `path` — issue. Recommendation.

## Freshness / Staleness Issues
- [High|Medium|Low] `path` — issue. Recommendation.

## Index / Log Issues
- [High|Medium|Low] `path` — issue. Recommendation.

## Recommended Actions
1. ...
2. ...
```

If there are no findings in a section, write `- None`.
