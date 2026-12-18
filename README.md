# Wiki-LLM

LLM-maintained research wiki. Source documents go in `raw/`, generated pages live under `wiki/`, and reports go in `outputs/`.

## Instructions and commands

- `UNIVERSAL.md` — canonical conventions and workflows.
- `makefile` — convenience commands.

### AI workflows

- `make init` — initialize the canonical wiki structure (`@wiki-init`).
- `make update` — ingest new/changed `raw/` data (`@wiki-update`).
- `make lint` — audit formatting, references, and freshness (`@wiki-lint`).
- `make about` — regenerate `About.md` (`@repo-about`).
- `make setup` — initialize, update, lint, document, and map the repository.

## Examples

### First-time setup

Initialize the wiki folders and baseline pages:

```bash
make init
```

### Add and ingest source material

Place source documents in `raw/` (never edit generated wiki content there), then ingest them:

```bash
cp ~/Downloads/my-notes.md raw/
make update
```

### Ask a question

Run a quick question through the configured OpenCode model:

```bash
make ask "What are the main concepts covered in this wiki?"
```

### Run maintenance tasks

Regenerate the repository overview or audit wiki quality:

```bash
make about
make lint
```

### Run the full workflow

Initialize, ingest, lint, regenerate docs, and generate the project diagram in one pass:

```bash
make setup
```

### Use a different model

Override the default model for any AI-backed target:

```bash
make update MODEL=opencode/your-model-id
```
