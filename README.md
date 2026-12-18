# My valley
Run `bash tool.sh [directory]` to count immediate entries, including hidden ones, without following symlinks. Requires Bash; defaults to the current directory.

Use `bash tool.sh -h` or `bash tool.sh --help` for usage.

Unknown options return status 2. Use `--` before any directory name starting with `-`.

Use `bash tool.sh -- --help` to count a directory named `--help`, or `bash tool.sh -- -h` for one named `-h`. An optional `--` ends option handling.

Run argument-parsing tests with `bash tests/test_tool.sh`.
