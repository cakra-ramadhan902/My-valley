#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: bash tool.sh [directory]\n'
}

if (( $# > 1 )); then
  usage >&2
  exit 2
fi
if [[ ${1:-} == --help ]]; then
  usage
  exit 0
fi

directory=${1-.}
if [[ ! -d "$directory" || ! -r "$directory" || ! -x "$directory" ]]; then
  printf 'Cannot read directory: %s\n' "$directory" >&2
  exit 1
fi

shopt -s nullglob dotglob
files=0
directories=0
links=0
other=0
for entry in "$directory"/*; do
  if [[ -L "$entry" ]]; then
    links=$((links + 1))
  elif [[ -d "$entry" ]]; then
    directories=$((directories + 1))
  elif [[ -f "$entry" ]]; then
    files=$((files + 1))
  else
    other=$((other + 1))
  fi
done

printf 'My valley: %s\n' "$directory"
printf 'Files: %d\nDirectories: %d\nLinks: %d\nOther: %d\n' \
  "$files" "$directories" "$links" "$other"
