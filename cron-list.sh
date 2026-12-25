#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash cron-list.sh [--raw]"
  echo "List active crontab entries for the current user."
}

raw=0
if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  usage
  exit 0
elif [[ "${1:-}" == "--raw" ]]; then
  raw=1
fi

if ! command -v crontab >/dev/null 2>&1; then
  echo "Error: crontab command not available." >&2
  exit 1
fi

output="$(crontab -l 2>/dev/null || true)"
if [[ -z "$output" ]]; then
  echo "No crontab entries found for user ${USER:-current}."
  exit 0
fi

if [[ $raw -eq 1 ]]; then
  printf '%s
' "$output"
else
  printf '%s
' "$output" | grep -vE '^\s*(#|$)' | nl -ba
fi
