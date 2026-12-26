# Wiki-LLM
## Description
This is an LLM-driven research wiki system designed to transform raw data (articles, papers, notes) into a structured, interlinked, and searchable knowledge base. The system uses an LLM-maintained approach where automated "skills" handle the ingestion, synthesis, linting, and querying of information. It maintains a strict separation between source data and generated wiki content, ensuring data integrity while building a sophisticated knowledge graph via Markdown and YAML.

The system operates on a "Loop of Knowledge" architecture, where the LLM acts as the primary agent interacting with a structured file system 

## Project Requirements 
### Shall 
- The `setup` step stores configuration details to `.config`.
- Wiki operations (i.e. update, query, etc.) use the variable values set in `.config`.
  - These values are used in the makefile and skills. 
- Never modify contents in the $(DATA) directory. 
- Support MacOS, Linux, and Windows. 
- At minimum, support processing the following file types: .md, .pdf, .txt, .docx
### Should 

## Makefile Requirements 
### Shall 
- The name shall be 'makefile', not 'Makefile' 
- Each target shall include an addition to the 'help' target
- Variable `SHELL` specifies to use 'bash'. Configurable, but intended to never change. 
- Variable `MKDIR` is set to 'mkdir -p'. Used in makefile whenever a new directory needs to be created. 
- Variable `DATA` specifies the path to the source documents (articles, papers, notes). Never modify these. (Default: raw/)
- Variable `WIKI` specifices the path to the generated wiki.   (Default: Wiki/)
- Variable `MODEL` specifies the model to use with OpenCode.   (Default: opencode/big-pickle)
### Should 
- Colorful text output where it makes sense. Colorful output is encouraged. 
### Targets
- about       : Regenerate About.md using the repo-about skill .opencode/skills/repo-about
- doxy        : Generate doxygen documentation
- explain     : Explains the repository as an AI model would : print to console
- help        : Prints the help for each target, basic use case examples, and dumps the configured parameters
- init        : Initialize wiki structure using the wiki-init skill .opencode/skills/wiki-init 
- lint        : Lint wiki formatting, references, and freshness using the wiki-lint skill .opencode/skills/wiki-lint 
- list-models : List all the models available to OpenCode. 
- readme      : Maintain README.md using the readme-maintainer skill .opencode/skills/readme-maintainer 
- salt        : Generate the PlantUML salt diagram which displays the stats of this project using the wiki-salt skill .opencode/skills/wiki-salt
- setup       : Initializes, ingests, lints, and generates supporting documentation. 
- query       : Query the generated wiki using the wiki-query skill .opencode/skills/wiki-query 
- ingest      : Ingest wiki from new $(DATA)/ data using the wiki-ingest skill .opencode/skills/wiki-update 


## Project Structure 
### Static
- .gitignore 
- "<PROJECTNAME>.code-workspace" : VS Code workspace file to bring up IDE 
- `$(DATA)/` : Immutable source documents (articles, papers, notes). The ground truth of the system and is never modified. 
### Generated
- .config             : Configuration details set during `setup`. Holds at least $(DATA), $(MODEL), and $(MODEL)
- `.opencode/skills/` : Installed OpenCode skills
- `docs/`             : Project documentation (Doxygen, custom, etc)
- `outputs/`          : Generated outputs: reports, comparisons, slides, charts, and lint results.
- `$(WIKI)`           : LLM-maintained wiki. All content pages are Markdown with YAML frontmatter.
- `$(WIKI)/index.md`  : Master content catalog. Update on every create/modify operation.
- `$(WIKI)/log.md`    : Append-only operation log.
- `$(WIKI)/sources/`  : One summary page per ingested source.
- `$(WIKI)/concepts/` : Individual concept/entity articles.
- `$(WIKI)/topics/`   : Broader topic overviews.

## Skills
- readme-maintainer : Updates README.md 
- repo-about        : Regenerate About.md
- wiki-init         : Initialize wiki structure
- wiki-lint         : Maintains consistency and health. Checks formatting, references, and freshness 
- wiki-salt         : Generate the PlantUML salt diagram which displays the stats of this project
- wiki-query        : Synthesizes answers by traversing the wiki.
- wiki-ingest       : Summarizes data and updates the wiki structure.

## Workflows 
### Ingest
1. Read the source document in `$(DATA)/`.
2. Discuss key takeaways with the user.
3. Create `$(WIKI)/sources/[source-name].md` summary.
4. Update or create concept/entity pages as needed.
5. Update `$(WIKI)/index.md` with new entries.
6. Append to `$(WIKI)/log.md`.

### Query
1. Read `$(WIKI)/index.md` to identify relevant pages.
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

## Article Format
Every wiki content page (excluding `$(WIKI)/index.md` and `$(WIKI)/log.md`) must have YAML frontmatter:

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
- An executive summary. 
- `[[wikilinks]]` for internal cross-references.
- A `## Sources` section at the bottom linking back to `$(DATA)/` documents.

## Rules 
- Always update `$(WIKI)/index.md` when creating or modifying articles.
- Append to `$(WIKI)/log.md` when creating or materially changing articles.
- Use `[[double bracket]]` links for all internal cross-references.
- Never delete or modify files in `$(DATA)/`.
- When adding new information, cite the source file from `$(DATA)/`.
- Use kebab-case filenames matching the concept (e.g. `attention-mechanism.md`).
- Source references always link back to `$(DATA)/` file paths.

## Error Handling 
- If $(WIKI) does not exist when trying query or lint, print a message and abort. 
- If $(DATA) does not exist when trying to ingest, print a message and abort. 
