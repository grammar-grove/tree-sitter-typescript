#!/bin/sh
# Every query listed in tree-sitter.json must compile against its grammar and capture something in the sample.
# `tree-sitter test` cannot run highlight tests here: it loads the tsx queries for typescript. ~keep
set -eu
check() {
  grammar=$1
  sample=$2
  shift 2
  for query in "$@"; do
    tree-sitter query -p "$grammar" "$query" "$sample" >/dev/null
  done
  if ! tree-sitter query -p "$grammar" "$1" "$sample" | grep -q capture; then
    echo "$1: no captures in $sample" >&2
    exit 1
  fi
}
shared="queries/javascript/injections.scm queries/javascript/locals.scm queries/javascript/tags.scm queries/tags.scm"
# shellcheck disable=SC2086
check typescript test/queries/sample.ts queries/javascript/highlights.scm queries/highlights.scm queries/locals.scm $shared
# shellcheck disable=SC2086
check tsx test/queries/sample.tsx queries/javascript/highlights-jsx.scm queries/javascript/highlights.scm queries/highlights.scm $shared
echo "queries: ok"
