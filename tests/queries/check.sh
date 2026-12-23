#!/bin/sh
# Compares query captures with the recorded ones. Needs grammars/templ at the pinned commit.
# After an intended change, run with --update and review the diff.
set -eu
cd "$(dirname "$0")/../../grammars/templ"
tests=../../tests/queries

captures() {
  tree-sitter query ../../languages/templ/injections.scm "$tests/injections.templ"
  tree-sitter query ../../languages/templ/highlights.scm "$tests/injections.templ" |
    grep -o 'tag\.doctype.*'
}

actual=$(captures)
if [ "${1:-}" = --update ]; then
  printf '%s\n' "$actual" > "$tests/injections.expected"
else
  printf '%s\n' "$actual" | diff "$tests/injections.expected" -
fi
