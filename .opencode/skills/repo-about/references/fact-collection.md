# Fact Collection

Run these from the repository root before writing `About.md`. The numbers in the document are load-bearing; the existing file is not evidence. Record actual output, then round consistently (sizes to the nearest `KB`/`MB`, counts to whole numbers, shares to the nearest `5%`).

If a path does not exist, record it as **absent** and move on. Do not turn a failed command into a guess.

## Inventory commands

| Fact | Command |
|---|---|
| Repo size | `du -sh .` |
| `raw/` size | `du -sh raw 2>/dev/null \|\| printf 'raw/: absent\n'` |
| Source files by extension | `if [ -d raw ]; then find raw -type f -not -name '.DS_Store' \| sed 's/.*\.//' \| tr 'A-Z' 'a-z' \| sort \| uniq -c \| sort -rn; else printf 'raw/: absent\n'; fi` |
| Raw file total | `if [ -d raw ]; then find raw -type f -not -name '.DS_Store' \| wc -l; else printf 'raw/: absent\n'; fi` |
| Raw top-level domains | `if [ -d raw ]; then find raw -maxdepth 1 -mindepth 1 -type d \| sort; else printf 'raw/: absent\n'; fi` |
| Domain file counts | `if [ -d raw ]; then find raw -mindepth 1 -maxdepth 1 -type d -exec sh -c 'printf "%5s  %s\n" "$(find "$1" -type f -not -name ".DS_Store" \| wc -l)" "$1"' _ {} \; \| sort -rn; else printf 'raw/: absent\n'; fi` |
| Docs files | `find docs -type f -not -name '.DS_Store' \| sort` |
| Wiki markdown files | `if [ -d wiki ]; then find wiki -type f -name '*.md' \| sort; else printf 'wiki/: absent\n'; fi` |
| Wiki concepts | `if [ -d wiki/concepts ]; then find wiki/concepts -type f -name '*.md' \| sort; else printf 'wiki/concepts/: absent\n'; fi` |
| Wiki topics | `if [ -d wiki/topics ]; then find wiki/topics -type f -name '*.md' \| sort; else printf 'wiki/topics/: absent\n'; fi` |
| Wiki source summaries | `if [ -d wiki/sources ]; then find wiki/sources -type f -name '*.md' \| sort; else printf 'wiki/sources/: absent\n'; fi` |
| Wiki word count | `if [ -d wiki ]; then find wiki -type f -name '*.md' -exec cat {} + \| wc -w; else printf 'wiki/: absent\n'; fi` |
| Index entries | `if [ -f wiki/index.md ]; then grep -c '\[\[.*\]\]' wiki/index.md; else printf 'wiki/index.md: absent\n'; fi` |
| Outputs contents | `if [ -d outputs ]; then ls -A outputs; else printf 'outputs/: absent\n'; fi` |
| Legacy `output/` check | `if [ -d output ]; then ls -A output; else printf 'output/: absent\n'; fi` |
| Legacy root index check | `if [ -f _index.md ]; then wc -l _index.md; else printf '_index.md: absent\n'; fi` |
| Make targets | `grep -nE '^[a-zA-Z_-]+:' makefile` |
| Installed skill files | `find .opencode/skills -maxdepth 2 -type f -name 'SKILL.md' \| sort` |
| Installed skill directories | `find .opencode/skills -mindepth 2 -maxdepth 2 -type d \| sort` |
| Git branch | `git branch --show-current 2>/dev/null \|\| printf 'not a git repo\n'` |
| Commit state | `git log --oneline -1 2>&1` |
| Untracked/modified count | `git status --short 2>/dev/null \| wc -l \|\| printf 'not a git repo\n'` |
| Latest log dates | `if [ -f wiki/log.md ]; then tail -40 wiki/log.md; else printf 'wiki/log.md: absent\n'; fi` |
| Dated frontmatter | `if [ -d wiki ]; then grep -rh -E '^(created\|updated\|last_updated):' wiki --include='*.md' 2>/dev/null \| sort \| uniq -c; else printf 'wiki/: absent\n'; fi` |
| Doxygen config | `grep -nE '^(PROJECT_NAME\|OUTPUT_DIRECTORY\|INPUT\|GENERATE_HTML)' docs/Doxyfile \| head` |

Run commands in small groups so output stays readable; filter with `head`/`sort` when a tree is large.

## Reading the repository

Beyond counts, read:

1. `UNIVERSAL.md` — the project's source of truth for conventions. Canonical paths are `outputs/` and `wiki/index.md`; report any residual legacy paths rather than treating them as current.
2. `README.md` — example prompts and links worth citing.
3. `makefile` — quote real target bodies, not a paraphrase.
4. `.opencode/skills/*/SKILL.md` — installed automation (`repo-about`, `wiki-init`, `wiki-update`, `wiki-lint`).
5. `wiki/log.md` — build timeline and most recent ingestion, if present.
6. `wiki/index.md` — master catalog, if present.
7. `docs/doxygen.sh` and the header of `docs/Doxyfile` — documentation tooling.
8. `Wiki-LLM.code-workspace` — editor workspace state.
9. The current `About.md` — layout to preserve and claims to re-verify.

## Consistency rules

- The repo-size share (`raw/` as a fraction of total) is reported only when `raw/` exists.
- Article counts in `Directory Map`, `Content Domains`, and `Current State` must agree with the `find wiki/...` results. If `wiki/` is absent, write that it is not initialized; do not write "0 words" unless measured.
- If the workspace is not a Git repository, say so plainly. Do not say "no commits exist" unless `git` confirms a repository with zero commits.
- If `UNIVERSAL.md` conflicts with an implemented skill, report the conflict in `Current State`. Use the skill-implemented convention for the document's normative sections, but label it as the implemented convention.
- "Currently empty", "not initialized", and similar status claims get re-tested every run; delete them when no longer true.
- If `du -sh` reports `964K`, write `964 KB`; do not convert to `0.96 MB` unless the existing document already does.
- Never fabricate a "last updated" date. Use dates found in `wiki/log.md` or frontmatter; if none exist, say there is no dated log yet.

## Failure handling

- If a command fails because a path no longer exists, remove that row from the document rather than keeping a dead reference.
- If a metric is ambiguous (hidden files, mixed extensions), state the counting rule in parentheses or drop the precision.
- Never invent a directory, file, target, or convention that cannot be verified in the current repo.
