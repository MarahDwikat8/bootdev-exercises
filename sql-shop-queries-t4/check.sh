#!/usr/bin/env bash
# Runs every query in queries/ against a fresh copy of the shop database
# and compares the output with the matching file in expected/.
#
# Usage:
#   ./check.sh             check all queries
#   ./check.sh 05          check only queries whose file name starts with 05
#   ./check.sh --update    rewrite expected/ from the current queries
#   ./check.sh --show 05   print the output of query 05 without comparing
set -uo pipefail
cd "$(dirname "$0")"
shopt -s nullglob

if ! command -v sqlite3 >/dev/null 2>&1; then
  echo "sqlite3 is not installed or not on PATH. See README.md." >&2
  exit 1
fi

mode="check"
filter=""
for arg in "$@"; do
  case "$arg" in
    --update) mode="update" ;;
    --show)   mode="show" ;;
    *)        filter="$arg" ;;
  esac
done

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT
base_db="$work_dir/base.db"

if ! sqlite3 "$base_db" < schema.sql || ! sqlite3 "$base_db" < seed.sql; then
  echo "Failed to build the database from schema.sql + seed.sql" >&2
  exit 1
fi

queries=(queries/"$filter"*.sql)
if [ ${#queries[@]} -eq 0 ]; then
  echo "No query files match queries/${filter}*.sql" >&2
  exit 1
fi

mkdir -p expected
pass=0
fail=0

for query in "${queries[@]}"; do
  name=$(basename "$query" .sql)
  run_db="$work_dir/run.db"
  cp "$base_db" "$run_db" # fresh DB per query, so CREATE INDEX etc. never leak
  actual=$(sqlite3 -bail -table "$run_db" < "$query" 2>&1)

  case "$mode" in
    show)
      echo "== $name"
      printf '%s\n\n' "$actual"
      ;;
    update)
      printf '%s\n' "$actual" > "expected/$name.txt"
      echo "updated  $name"
      ;;
    check)
      if [ ! -f "expected/$name.txt" ]; then
        echo "MISSING  $name  (no expected/$name.txt)"
        fail=$((fail + 1))
      elif diff -u --label "expected/$name.txt" --label "your output" \
             "expected/$name.txt" <(printf '%s\n' "$actual") > "$work_dir/diff.txt"; then
        echo "PASS     $name"
        pass=$((pass + 1))
      else
        echo "FAIL     $name"
        sed 's/^/         /' "$work_dir/diff.txt"
        fail=$((fail + 1))
      fi
      ;;
  esac
done

if [ "$mode" = "check" ]; then
  echo
  echo "$pass passed, $fail failed"
  [ "$fail" -eq 0 ]
fi