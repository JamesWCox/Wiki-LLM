# Canonical wiki structure (v2)

This reference is an implementation checklist derived from `UNIVERSAL.md`, the project's source of truth for conventions.

## Canonical directories

```text
.
├── raw/                  # Immutable source documents (never modify)
├── wiki/                 # LLM-maintained wiki
│   ├── index.md          # Master content catalog
│   ├── log.md            # Append-only operation log
│   ├── sources/          # One summary page per ingested source
│   ├── concepts/         # Concept/entity pages
│   └── topics/           # Broader topic overviews
├── outputs/              # Generated reports/slides/lint results
│   ├── lint-YYYY-MM-DD.md
│   └── health-check.md   # Rolling latest lint summary
├── docs/                 # Project documentation (existing)
└── .opencode/skills/     # Installed OpenCode skills
```

## Legacy conventions to detect

These are not canonical. Report them; do not silently move or delete existing content.

| Legacy path/convention | Canonical replacement | Action |
|---|---|---|
| `output/` (singular) | `outputs/` | Preserve existing files; migrate/copy only with explicit confirmation. |
| `output/_index.md` or root `_index.md` | `wiki/index.md` | Preserve content; merge or leave a pointer only with confirmation. |
| Frontmatter with only `tags` / `last_updated` | Full canonical schema below | Accept `tags` / `last_updated` as optional extras; do not treat them as a substitute schema. |
| `makefile` targets that do not match installed skills | Current `init/update/lint/about` targets | Report as drift; do not rewrite beyond requested work. |

## Canonical page frontmatter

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

Optional compatible fields: `tags`, `last_updated`. When both are present, `updated` is canonical.

Every content page also has a 2–3 sentence summary at the top, `[[wikilinks]]` for internal links, and a `## Sources` section at the bottom linking back to `raw/`.

## Seed: `wiki/index.md`

```md
# Wiki Index

Master catalog of wiki pages. Update this file whenever a page is created, renamed, or materially changed.

## Sources
| Page | Source | Summary | Updated |
|---|---|---|---|

## Concepts
| Page | Summary | Confidence | Updated |
|---|---|---|---|

## Topics
| Page | Summary | Confidence | Updated |
|---|---|---|---|

## Comparisons / Reports
| Page | Summary | Sources | Updated |
|---|---|---|---|
```

## Seed: `wiki/log.md`

```md
# Wiki Log

Append-only log of wiki operations.

<!-- Add newest entries at the top. -->

## YYYY-MM-DD - Init
- Action: Initialized wiki structure
- Notes: Created canonical directories and seed files
- Files:
  - wiki/index.md
  - wiki/log.md
```

## Seed: source summary page (`wiki/sources/<source-name>.md`)

```md
---
title: <Source Name>
type: source-summary
sources:
  - raw/<path-to-source>
related: []
created: YYYY-MM-DD
updated: YYYY-MM-DD
confidence: medium
---

## Summary
Brief 2–3 sentence summary of the source.

## Key Takeaways
- 

## Concepts Extracted
- [[concept-name]]

## Sources
- `raw/<path-to-source>`

## Open Questions / Follow-ups
- 
```

## Init checklist

- [ ] Create missing canonical directories (idempotent).
- [ ] Create `wiki/index.md` if missing (do not overwrite existing).
- [ ] Create `wiki/log.md` if missing (do not overwrite existing).
- [ ] If `output/` exists, plan/migrate to `outputs/`.
- [ ] If `_index.md` or `output/_index.md` exists, reconcile with `wiki/index.md`.
- [ ] Record residual drift found in `README.md` / `makefile` / `UNIVERSAL.md`.
- [ ] Append an init entry to `wiki/log.md` (only when init changes were made).
- [ ] Report what was created, skipped, and what needs manual decision.
