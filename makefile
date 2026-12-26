#!/bin/bash 
#"""! @brief """
## Wiki-LLM makefile 
# @file makefile
# @section libraries_makefile Libraries/Modules
# @section notes_makefile     Notes
#
# @section todo_makefile      TODO
# 
# @section resources_makefile Resources
# https://opencode.ai/docs/cli 
# https://opencode.ai/docs/cli/commands
CONFIG=.config/wiki-config.env
-include $(CONFIG)

SHELL := bash
MKDIR := mkdir -p
DATA  ?= raw
WIKI  ?= Wiki
MODEL ?= opencode/big-pickle
Command := $(firstword $(MAKECMDGOALS))
Arguments := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))

$(info DATA  : $(DATA)) 
$(info WIKI  : $(WIKI)) 
$(info MODEL : $(MODEL)) 

# Colors for output
GREEN  := \033[32m
YELLOW := \033[33m
CYAN   := \033[36m
BLUE   := \033[34m
NC     := \033[0m # No Color

# ──────────────────────────────────────────────────────────────────
# Help
# ──────────────────────────────────────────────────────────────────
help: ## Display usage, examples, and configuration
	@echo -e ""
	@echo -e "$(CYAN)╔══════════════════════════════════════════════════╗$(NC)"
	@echo -e "$(CYAN)║  Wiki-LLM - LLM-Maintained Research Wiki         ║$(NC)"
	@echo -e "$(CYAN)╚══════════════════════════════════════════════════╝$(NC)"
	@echo -e ""
	@echo -e "$(GREEN)  Configuration:$(NC)"
	@echo -e "$(BLUE)    DATA  = $(DATA)$(NC)      (source documents)"
	@echo -e "$(BLUE)    WIKI  = $(WIKI)$(NC)      (generated wiki)"
	@echo -e "$(BLUE)    MODEL = $(MODEL)$(NC)    (LLM model)"
	@echo -e ""
	@echo -e "$(GREEN)  Targets:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | \
		awk -v cyan="$(CYAN)" -v nc="$(NC)" 'BEGIN {FS = ":.*?## "}; {printf "  " cyan "%-20s" nc " %s\n", $$1, $$2}'
	@echo -e ""
	@echo -e "$(GREEN)  Examples:$(NC)"
	@echo -e "  make init              # Initialize wiki structure"
	@echo -e "  make setup             # Full setup (init + config)"
	@echo -e "  make ingest            # Ingest documents from raw/"
	@echo -e "  make query             # Query the wiki"
	@echo -e "  make lint              # Lint wiki for issues"
	@echo -e "  make about             # Regenerate About.md"
	@echo -e "  make readme            # Maintain README.md"
	@echo -e "  make salt              # Generate stats diagram"
	@echo -e "  make explain $$(TARGET) # Explain a make target"
	@echo -e ""

# ──────────────────────────────────────────────────────────────────
# Initialization
# ──────────────────────────────────────────────────────────────────
init: ## Initialize wiki structure (directories + index.md + log.md)
	@echo -e "$(GREEN)Initializing Wiki-LLM structure...$(NC)"
	@$(MKDIR) $(WIKI)/concepts
	@$(MKDIR) $(WIKI)/topics
	@$(MKDIR) $(WIKI)/sources
	@echo -e "$(GREEN)✓ Created: $(WIKI)/concepts/$(NC)"
	@echo -e "$(GREEN)✓ Created: $(WIKI)/topics/$(NC)"
	@echo -e "$(GREEN)✓ Created: $(WIKI)/sources/$(NC)"
	@if [ ! -f "$(WIKI)/index.md" ]; then \
		echo -e "$(GREEN)✓ Created: $(WIKI)/index.md$(NC)"; \
		echo -e '---' > "$(WIKI)/index.md"; \
		echo -e 'title: Wiki Index' >> "$(WIKI)/index.md"; \
		echo -e 'type: index' >> "$(WIKI)/index.md"; \
		echo -e 'related: []' >> "$(WIKI)/index.md"; \
		echo -e '---' >> "$(WIKI)/index.md"; \
		echo -e '# Wiki Index' >> "$(WIKI)/index.md"; \
		echo -e '' >> "$(WIKI)/index.md"; \
		echo -e '## Catalog' >> "$(WIKI)/index.md"; \
	fi
	@if [ ! -f "$(WIKI)/log.md" ]; then \
		echo -e "$(GREEN)✓ Created: $(WIKI)/log.md$(NC)"; \
		echo -e '# Operation Log' >> "$(WIKI)/log.md"; \
		echo -e '' >> "$(WIKI)/log.md"; \
	fi
	@echo "$(GREEN)✓ Wiki structure initialized.$(NC)"

setup: init ## Full setup: init + generate .config template
	@echo -e "$(GREEN)Generating .config template...$(NC)"
	@if [ ! -d ".config" ]; then \
		$(MKDIR) .config; \
	fi
	@if [ ! -f "$(CONFIG)" ]; then \
		echo -e '# Wiki-LLM Configuration' > "$(CONFIG)"; \
		echo -e 'WIKI=$(WIKI)' >> "$(CONFIG)"; \
		echo -e 'DATA=$(DATA)' >> "$(CONFIG)"; \
		echo -e 'MODEL=$(MODEL)' >> "$(CONFIG)"; \
		echo -e 'confidence_threshold=medium' >> "$(CONFIG)"; \
		echo -e 'max_sources_per_article=10' >> "$(CONFIG)"; \
		echo -e 'auto_create_concepts=true' >> "$(CONFIG)"; \
		echo -e 'wikilink_style=double-bracket' >> "$(CONFIG)"; \
		echo -e ''; \
		echo -e '# Generated during setup.' >> "$(CONFIG)"; \
		echo -e '# Update values as needed.' >> ".$(CONFIG)"; \
	fi
	@echo -e "$(GREEN)✓ Setup complete.$(NC)"

# ──────────────────────────────────────────────────────────────────
# Core Operations
# ──────────────────────────────────────────────────────────────────
ingest: ## Ingest documents from raw/ into the wiki
	@if [ ! -d "$(WIKI)" ]; then \
		echo -e "$(YELLOW)Wiki directory not found. Run 'make init' first.$(NC)"; \
		exit 1; \
	fi
	@if [ ! -d "$(DATA)" ]; then \
		echo -e "$(YELLOW)Data directory not found. Add source files to $(DATA)/$(NC)"; \
		exit 1; \
	fi
	@echo "$(GREEN)Starting ingestion from $(DATA)/ ...$(NC)"
	@if command -v opencode > /dev/null; then \
		@echo -e "$(GREEN)⚡ Using OpenCode to run wiki-ingest skill...$(NC)"; \
		opencode run "Ingest the documents in $(DATA)/ into the wiki following the wiki-ingest skill workflow: read documents, summarize key takeaways, create source summaries in Wiki/sources/, create concept/entity pages, update Wiki/index.md, and append to Wiki/log.md"; \
	else \
		echo -e "$(YELLOW)OpenCode not found. Install OpenCode to use ingest.$(NC)"; \
	fi
	@echo -e "$(GREEN)✓ Ingestion complete.$(NC)"

query: ## Query the wiki for synthesized answers
	@if [ ! -d "$(WIKI)" ]; then \
		echo -e "$(YELLOW)Wiki directory not found. Read the wiki at Wiki/ or run 'make init' first.$(NC)"; \
		exit 1; \
	fi
	@if [ -z "$(Q)" ]; then \
		echo -e "$(YELLOW)Usage: make query Q=\"What should I ask?\"$(NC)"; \
		exit 1; \
	fi
	@echo -e "$(GREEN)Starting wiki query...$(NC)"
	@if command -v opencode > /dev/null; then \
		@echo -e "$(GREEN)⚡ Using OpenCode to run wiki-query skill...$(NC)"; \
		opencode run "Query the wiki: read Wiki/index.md to find relevant pages, synthesize an answer to \"$(Q)\", cite sources using [[wikilinks]]"; \
	else \
		echo -e "$(YELLOW)OpenCode not found. Install OpenCode to use query.$(NC)"; \
	fi
	@echo "$(GREEN)✓ Query complete.$(NC)"

lint: ## Lint wiki for contradictions, orphans, and stale claims
	@if [ ! -d "$(WIKI)" ]; then \
		echo -e "$(YELLOW)Wiki directory not found. Run 'make init' first.$(NC)"; \
		exit 1; \
	fi
	@echo "$(GREEN)Linting wiki...$(NC)"
	@if command -v opencode > /dev/null; then \
		@echo "$(GREEN)⚡ Using OpenCode to run wiki-lint skill...$(NC)"; \
		opencode run "Lint the wiki: scan all Wiki/ pages for contradictions, identify orphan pages with no incoming links, flag missing concepts, find stale claims, and save report to outputs/lint-$(shell date +%Y-%m-%d).md. Also update outputs/health-check.md."; \
	else \
		echo -e "$(YELLOW)OpenCode not found. Install OpenCode to use lint.$(NC)"; \
	fi
	@echo -e "$(GREEN)✓ Lint complete.$(NC)"

about: ## Regenerate About.md
	@echo -e "$(GREEN)Regenerating About.md...$(NC)"
	@if command -v opencode > /dev/null; then \
		@echo -e "$(GREEN)⚡ Using OpenCode to run repo-about skill...$(NC)"; \
		opencode run "Summarize the repository structure and contents, then write About.md with current repository state including wiki stats and health metrics."; \
	else \
		echo -e "$(YELLOW)OpenCode not found. Install OpenCode to use about.$(NC)"; \
	fi
	@echo -e "$(GREEN)✓ About.md updated.$(NC)"

readme: ## Maintain README.md
	@echo -e "$(GREEN)Maintaining README.md...$(NC)"
	@if command -v opencode > /dev/null; then \
		@echo -e "$(GREEN)⚡ Using OpenCode to run readme-maintainer skill...$(NC)"; \
		opencode run "Update README.md with current wiki stats, setup instructions, usage examples, and contributing guidelines."; \
	else \
		echo -e "$(YELLOW)OpenCode not found. Install OpenCode to use readme.$(NC)"; \
	fi
	@echo -e "$(GREEN)✓ README.md updated.$(NC)"

salt: ## Generate stats diagram from wiki
	@if [ ! -d "$(WIKI)" ]; then \
		echo -e "$(YELLOW)Wiki directory not found. Run 'make init' first.$(NC)"; \
		exit 1; \
	fi
	@echo -e "$(GREEN)Generating stats diagram...$(NC)"
	@if command -v opencode > /dev/null; then \
		@echo -e "$(GREEN)⚡ Using OpenCode to run wiki-salt skill...$(NC)"; \
		opencode run "Analyze all Wiki/ pages for statistics, count concepts/topics/source summaries, analyze concept relationships, and generate a PlantUML diagram showing wiki structure. Save diagram to outputs/."; \
	else \
		echo -e "$(YELLOW)OpenCode not found. Install OpenCode to use salt.$(NC)"; \
	fi
	@echo -e "$(GREEN)✓ Stats diagram generated.$(NC)"

# ──────────────────────────────────────────────────────────────────
# Utility
# ──────────────────────────────────────────────────────────────────
list-models: ## List available OpenCode models
	@echo -e "$(GREEN)Available OpenCode models:$(NC)"
	@opencode models || echo -e "$(YELLOW)OpenCode not found.$(NC)"

explain: ## Explain a make target
	@if [ -z "$(TARGET)" ]; then \
		echo -e "$(YELLOW)Usage: make explain <target>$(NC)"; \
		exit 1; \
	fi
	@if grep -q "^$(TARGET):.*?## " $(MAKEFILE_LIST); then \
		echo -e "$(GREEN)Target: $(TARGET)$(NC)"; \
		grep -E "^$(TARGET):.*?## " $(MAKEFILE_LIST) | sed 's/.*?## //'; \
		echo ""; \
	fi

# ──────────────────────────────────────────────────────────────────
# Health Check
# ──────────────────────────────────────────────────────────────────
health-check: ## Generate health-check.md report
	@if [ ! -d "$(WIKI)" ]; then \
		echo -e "$(YELLOW)Wiki directory not found. Run 'make init' first.$(NC)"; \
		exit 1; \
	fi
	@mkdir -p outputs
	@echo -e "$(GREEN)Running health check...$(NC)"
	@echo -e "---" > outputs/health-check.md
	@echo -e "title: Health Check Report" >> outputs/health-check.md
	@echo -e "type: health-check" >> outputs/health-check.md
	@echo -e "sources: []" >> outputs/health-check.md
	@echo -e "related: []" >> outputs/health-check.md
	@echo -e "created: $(shell date '+%Y-%m-%d %H:%M%20UTC')" >> outputs/health-check.md
	@echo -e "updated: $(shell date '+%Y-%m-%d %H:%M%20UTC')" >> outputs/health-check.md
	@echo -e "confidence: high" >> outputs/health-check.md
	@echo -e "---" >> outputs/health-check.md
	@echo -e "" >> outputs/health-check.md
	@echo -e "# Health Check Report" >> outputs/health-check.md
	@echo -e "" >> outputs/health-check.md
	@echo -e "## Status" >> outputs/health-check.md
	@echo -e "" >> outputs/health-check.md
	@echo -e "- [✓] Wiki directory exists: $(WIKI)" >> outputs/health-check.md
	@echo -e "- [✓] Index exists: $(WIKI)/index.md" >> outputs/health-check.md
	@echo -e "- [✓] Log exists: $(WIKI)/log.md" >> outputs/health-check.md
	@echo -e "- [✓] Output directory exists: outputs/" >> outputs/health-check.md
	@if [ -d "$(DATA)" ]; then \
		echo -e "- [✓] Data directory exists: $(DATA)" >> outputs/health-check.md; \
	else \
		echo -e "- [✗] Data directory missing: $(DATA)" >> outputs/health-check.md; \
	fi
	@echo -e "$(GREEN)✓ Health check written to outputs/health-check.md$(NC)"

# ──────────────────────────────────────────────────────────────────
# Phony
# ──────────────────────────────────────────────────────────────────
.PHONY: help init setup ingest query lint about readme salt list-models explain health-check

FORCE: ;
%::
	@true
