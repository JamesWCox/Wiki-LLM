# Wiki-LLM Instructions

## Project Structure

- `raw/` — Source documents (articles, papers, notes). Never modify these.
- `wiki/` — LLM-maintained wiki. All content pages are Markdown with YAML frontmatter.
- `wiki/index.md` — Master content catalog. Update on every create/modify operation.
- `wiki/log.md` — Append-only operation log.
- `wiki/sources/` — One summary page per ingested source.
- `wiki/concepts/` — Individual concept/entity articles.
- `wiki/topics/` — Broader topic overviews.
- `outputs/` — Generated outputs: reports, comparisons, slides, charts, and lint results.
- `docs/` — Project documentation (Doxygen config and helper script).
- `.opencode/skills/` — Installed OpenCode skills for init/update/lint/about.

## Article Format

Every wiki content page (excluding `wiki/index.md` and `wiki/log.md`) must have YAML frontmatter:

```yaml
---
title: Page Title
type: concept | entity | source-summary | comparison
sources:
  - raw/papers/filename.md
related:
  - "[[related-concept]]"
created: YYYY-MM-DD
updated: YYYY-MM-DD
confidence: high | medium | low
---
```

Optional compatible fields: `tags`, `last_updated`. When both are present, `updated` is canonical.

Every article must also have:

- A brief 2–3 sentence summary at the top.
- `[[wikilinks]]` for internal cross-references.
- A `## Sources` section at the bottom linking back to `raw/` documents.

## Rules

- Always update `wiki/index.md` when creating or modifying articles.
- Append to `wiki/log.md` when creating or materially changing articles.
- Use `[[double bracket]]` links for all internal cross-references.
- Never delete or modify files in `raw/`.
- When adding new information, cite the source file from `raw/`.
- Use kebab-case filenames matching the concept (e.g. `attention-mechanism.md`).
- Source references always link back to `raw/` file paths.

## Workflows

### Ingest

1. Read the source document in `raw/`.
2. Discuss key takeaways with the user.
3. Create `wiki/sources/[source-name].md` summary.
4. Update or create concept/entity pages as needed.
5. Update `wiki/index.md` with new entries.
6. Append to `wiki/log.md`.

### Query

1. Read `wiki/index.md` to identify relevant pages.
2. Read those pages and synthesize an answer.
3. Cite sources using `[[wikilinks]]`.
4. If the answer is novel and valuable, offer to save it as a new wiki page.

### Lint

1. Scan all wiki pages for contradictions.
2. Identify orphan pages (no incoming links).
3. Flag missing concepts referenced but not created.
4. Find stale claims superseded by newer sources.
5. Save the dated report to `outputs/lint-YYYY-MM-DD.md`.
6. Update `outputs/health-check.md` with the latest findings summary.
