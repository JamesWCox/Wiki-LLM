#!/bin/bash 
#"""! @brief """
# Sets the Doxygen variables
##
# @file doxygen.sh
# @section libraries_doxygen.sh Libraries/Modules
# @section notes_doxygen.sh     Notes
# @section todo_doxygen.sh      TODO
# @section resources_doxygen.sh Resources

DOXYGEN_INPUT=' README.md '
DOXYGEN_INPUT+=' wiki '
DOXYGEN_EXCLUDE_PATTERNS=' __init__.py '
DOXYGEN_EXCLUDE_PATTERNS+=' */__pycache__/* '

echo -e 'DOXYGEN_INPUT == ' ${DOXYGEN_INPUT}
echo -e 'DOXYGEN_EXCLUDE_PATTERNS == ' ${DOXYGEN_EXCLUDE_PATTERNS}

# Exports as Project/top-level dir name
export DOXYGEN_PROJECT_NAME=$(basename ${PWD})
export DOXYGEN_PROJECT_NUMBER=1.2.3 
export DOXYGEN_PROJECT_BRIEF='Welcome to the wiki'
export DOXYGEN_NUM_PROC_THREADS=0 # 0 for max
export DOXYGEN_PROJECT_LOGO='docs/project_logo.jpg'
export DOXYGEN_QUIET=NO
export DOXYGEN_WARNINGS=YES
export DOXYGEN_INPUT
#export DOXYGEN_EXCLUDE=* # Might not need 
export DOXYGEN_EXCLUDE_PATTERNS
export DOXYGEN_USE_MDFILE_AS_MAINPAGE=README.md
export DOXYGEN_HTML_OUTPUT=docs/html
export DOXYGEN_GENERATE_TREEVIEW=NO
export DOXYGEN_GENERATE_MAN=NO #YES doesn't quite work 
export DOXYGEN_HAVE_DOT=NO
export DOXYGEN_GENERATE_CLASS_GRAPH=YES
export DOXYGEN_COLLABORATION_GRAPH=YES
export DOXYGEN_GROUP_GRAPHS=YES
export DOXYGEN_INCLUDE_GRAPH=YES
export DOXYGEN_INCLUDED_BY_GRAPH=YES
export DOXYGEN_CALL_GRAPH=NO
export DOXYGEN_CALLER_GRAPH=NO
export DOXYGEN_GRAPHICAL_HIERARCHY=YES
export DOXYGEN_DIRECTORY_GRAPH=YES
export DOXYGEN_INTERACTIVE_SVG=NO

mkdir -p ${DOXYGEN_HTML_OUTPUT}
