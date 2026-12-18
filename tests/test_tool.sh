#!/usr/bin/env bash
set -euo pipefail

source "${BASH_SOURCE[0]%/*}/../tool.sh"

# Parser tests need no filesystem fixtures or external commands.
check() {
  local label=$1 expected_directory=$2 expected_help=$3 expected_status=$4
  shift 4
  local directory=stale show_help=stale status=0
  parse_args "$@" || status=$?

  if [[ $directory != "$expected_directory" ||
        $show_help != "$expected_help" ||
        $status != "$expected_status" ]]; then
    printf 'FAIL: %s (directory=%q, help=%s, status=%s)\n' \
      "$label" "$directory" "$show_help" "$status" >&2
    exit 1
  fi
}

check 'default directory' . 0 0
check 'ordinary directory' valley 0 0 valley
check 'spaces preserved' 'my valley' 0 0 'my valley'
check 'empty argument preserved' '' 0 0 ''
check 'help option' . 1 0 --help
check 'short help option' . 1 0 -h
check 'separator alone' . 0 0 --
check 'literal help directory' --help 0 0 -- --help
check 'literal short help directory' -h 0 0 -- -h
check 'literal separator directory' -- 0 0 -- --
check 'directory after separator' valley 0 0 -- valley
check 'empty directory after separator' '' 0 0 -- ''
check 'too many arguments' . 0 2 one two
check 'help with extra argument' . 0 2 --help extra
check 'short help with extra argument' . 0 2 -h extra
check 'too many after separator' . 0 2 -- one two
check 'unknown long option' . 0 2 --hlep
check 'unknown short option' . 0 2 -x
check 'dash-prefixed directory needs separator' . 0 2 -valley
check 'literal unknown long option' --hlep 0 0 -- --hlep
check 'literal unknown short option' -x 0 0 -- -x
check 'dash-prefixed directory after separator' -valley 0 0 -- -valley
check 'relative dash-prefixed directory' ./-valley 0 0 ./-valley

printf 'All argument-parsing tests passed.\n'
