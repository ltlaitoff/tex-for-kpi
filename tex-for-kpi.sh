#!/usr/bin/env bash

# This script allows you to set up documentation for a lab work without need to
# copy files from repository
#
# This script works in already created directories, of will create a new one if
# needed

HELP_MESSAGE=\
"Usage of tex-for-kpi shell script:

tex-for-kpi <options> <path>

Options:
-h, --help	- Show help message
-t, --title	- Overwrite default or set custom work title. Default work title is
	based on directory name in path. If path ends with \".\", default title 
	will be \"lab\". Title determine the name of .tex file in project.
<path>		- If path ends with a \".\", project will be initialized in current
	directory, otherwise new folder will be initialized.

Examples:

tex-for-kpi ./lab2
tex-for-kpi -t \"lab2\" .
tex-for-kpi -t \"lab2\" ./ai-lab2
"

TITLE_DEFAULT="lab"

TITLE=""

while [[ $# -gt 0 ]]; do
	case $1 in
		-h | --help)
			echo "$HELP_MESSAGE";
			exit
			;;
		-t | --title)
			TITLE="$2"
			shift # past argument
			shift # past value
			;;
		--* | -*)
			echo -e "Unknown option $1"
			exit 1
			;;
		*)
			POSITIONAL_ARGS+=("$1") # save positional arg
			shift                   # past argument
			;;
	esac
done

set -- "${POSITIONAL_ARGS[@]}" # restore positional parameters

if [ -z "$1" ]; then
  echo "Error: You need to provide a path"
  echo ""
  echo "$HELP_MESSAGE"
  exit 1
fi

TEX_ROOT=$(dirname "$0")
DIRECTORY=$1
DIR_BASENAME=$(basename "$1")

if [ ! -d "$DIRECTORY" ]; then
	mkdir "$DIRECTORY"
fi

if [ -z "$TITLE" ]; then
	if [ "$DIR_BASENAME" != "." ]; then 
		TITLE=$DIR_BASENAME
	else
		TITLE=$TITLE_DEFAULT
	fi
fi

cp "$TEX_ROOT/example.tex" "$DIRECTORY/$TITLE.tex"

cp "$TEX_ROOT/.gitignore" "$DIRECTORY/.gitignore"
cp "$TEX_ROOT/dstu-8302.bbx" "$DIRECTORY/dstu-8302.bbx"
cp "$TEX_ROOT/dstu-8302.cbx" "$DIRECTORY/dstu-8302.cbx"
cp "$TEX_ROOT/kpilab.cls" "$DIRECTORY/kpilab.cls"
cp "$TEX_ROOT/ref.bib" "$DIRECTORY/ref.bib"

mkdir "$DIRECTORY/images"
mkdir "$DIRECTORY/code"
mkdir "$DIRECTORY/data"

