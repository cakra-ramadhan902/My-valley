#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: bash tool.sh [--] [directory]\n'
}

parse_args() {
  directory=.
  show_help=0

  if [[ ${1-} == -- ]]; then
    shift
  elif (( $# == 1 )) && [[ $1 == --help || $1 == -h ]]; then
    show_help=1
    return 0
  elif [[ ${1-} == -* ]]; then
    return 2
  fi

  if (( $# > 1 )); then
    return 2
  fi
  directory=${1-.}
}

main() {
  local directory show_help
  if ! parse_args "$@"; then
    usage >&2
    return 2
  fi
  if (( show_help )); then
    usage
    return 0
  fi

  if [[ ! -d "$directory" || ! -r "$directory" || ! -x "$directory" ]]; then
    printf 'Cannot read directory: %s\n' "$directory" >&2
    return 1
  fi

  shopt -s nullglob dotglob
  local files=0 directories=0 links=0 other=0 entry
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
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
  main "$@"
fi
