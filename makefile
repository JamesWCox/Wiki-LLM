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
help::
SHELL=bash
MKDIR=mkdir -p
Command := $(firstword $(MAKECMDGOALS))
Arguments := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))

ifndef DATA
DATA=raw
endif

MODEL=opencode/big-pickle

# Aliases 
GREEN  = \033[0;32m
RED    = \033[0;31m
BLUE   = \033[0;34m
YELLOW = \033[33m
WHITE  = \033[37m
CLEAR  = \033[0m
SEP='====='
4SP='    '
H1=$(GREEN)
H2=$(WHITE)

HI=$(GREEN)
AI=$(YELLOW)
SEP=--------------------------------------------------------

help::
	@echo -e '${H2} ${SEP} ${CLEAR}'
	@echo -e '${H1} Configuration: ${CLEAR}'
	@echo -e '${H2} ${SEP} ${CLEAR}'
	@echo -e '${4SP}${H2} Data Location (DATA)  : $(DATA) ${CLEAR}'
	@echo -e '${4SP}${H2} Model         (MODEL) : $(MODEL) ${CLEAR}'
	@echo -e '${4SP}${H2} Arguments             : $(Arguments) ${CLEAR}'

# Non-AI Recipes (Green)
.PHONY= all doxy clean-doxy help FORCE
# AI Recipes (Yellow)
.PHONY= about ask explain init lint list-models readme salt setup update

all: help 

help::
	@echo -e '${H2} ${SEP} ${CLEAR}'
	@echo -e '${H1} Usage Examples ${CLEAR}'
	@echo -e '${H2} ${SEP} ${CLEAR}'
	@echo -e '${4SP}${H2} Specify a model: ${CLEAR}'
	@echo -e '${4SP}${YELLOW} > make <target> MODEL=opencode/modelxyz [ARGS] ${CLEAR}'
	@echo -e '${4SP}${H2} Specify the data location: ${CLEAR}'
	@echo -e '${4SP}${YELLOW} > make <target> DATA=path/to/directory [ARGS] ${CLEAR}'
	@echo -e '${4SP}${H2} Ask a question: ${CLEAR}'
	@echo -e '${4SP}${YELLOW} > make ask "Why do LSU fans smell like corndogs?" ${CLEAR}'

help::
	@echo -e '${H2} ${SEP} ${CLEAR}'
#
# Non-AI involved recipes 
#
help::
	@echo -e '${4SP}${HI} * doxy         : Generate doxygen documentation ${CLEAR}'
doxy: clean-doxy
	source docs/doxygen.sh && doxygen docs/Doxyfile
clean-doxy:
	@rm -rf docs/html docs/man


help::
	@echo -e '${H2} ${SEP} ${CLEAR}'
#
# AI involved recipes 
#
help::
	@echo -e '${4SP}${AI} * ask          : Ask a question from the command line ${CLEAR}'
ask:
	opencode run --model $(MODEL) "$(Arguments)"

help::
	@echo -e '${4SP}${AI} * explain      : Explains the repository as an AI model would : print to console ${CLEAR}'
explain:
	opencode run --model $(MODEL) "Explain this repository. "

# Regenerate About.md using the repo-about skill (.opencode/skills/repo-about)
help::
	@echo -e '${4SP}${AI} * about        : Regenerate About.md using the repo-about skill .opencode/skills/repo-about ${CLEAR}'
about:
	opencode run --model $(MODEL) "@repo-about Update About.md from the current repository state."

# Initialize wiki structure using the wiki-init skill (.opencode/skills/wiki-init)
help::
	@echo -e '${4SP}${AI} * init         : Initialize wiki structure using the wiki-init skill .opencode/skills/wiki-init ${CLEAR}'
init:
	opencode run --model $(MODEL) "@wiki-init Initialize this wiki project for first-time setup."

# Lint wiki using the wiki-lint skill (.opencode/skills/wiki-lint)
help::
	@echo -e '${4SP}${AI} * lint         : Lint wiki formatting, references, and freshness using the wiki-lint skill .opencode/skills/wiki-lint ${CLEAR}'
lint:
	opencode run --model $(MODEL) "@wiki-lint Audit the wiki for formatting, reference, and freshness issues."

help::
	@echo -e '${4SP}${AI} * list-models  : List all the models available to OpenCode. ${CLEAR}'
list-models:
	@echo -e "Available OpenCode Models:"
	@echo -e "--------------------------"
	opencode models 

# Maintain README.md using the readme-maintainer skill (.opencode/skills/readme-maintainer)
help::
	@echo -e '${4SP}${AI} * readme       : Maintain README.md using the readme-maintainer skill .opencode/skills/readme-maintainer ${CLEAR}'
readme:
	opencode run --model $(MODEL) "@readme-maintainer Update README.md from the current repository state."

help::
	@echo -e '${4SP}${AI} * salt         : Generate the PlantUML salt diagram which displays the stats of this project. ${CLEAR}'
salt:
	opencode run --model $(MODEL) "Generate the PlantUML salt diagram which displays the stats of this project and save it in 'docs/' as 'Structure.dart'. "

help::
	@echo -e '${4SP}${AI} * setup        : Initializes, updates, lints, and generates supporting documentation. ${CLEAR}'
setup: init update lint salt

# Update wiki using the wiki-update skill (.opencode/skills/wiki-update)
help::
	@echo -e '${4SP}${AI} * update       : Update wiki from new raw/ data using the wiki-update skill .opencode/skills/wiki-update ${CLEAR}'
update:
	opencode run --model $(MODEL) "@wiki-update Update the wiki with data added since the prior update or initialization."
	$(MAKE) readme
	$(MAKE) about



FORCE: ;
%::
	@true
