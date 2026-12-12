# My valley
Run `bash tool.sh [directory]` to count immediate entries, including hidden ones, without following symlinks. Requires Bash; defaults to the current directory.

Use `bash tool.sh -- --help` to count a directory named `--help`. An optional `--` ends option handling.

Run argument-parsing tests with `bash tests/test_tool.sh`.
