#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 TARGET_DIRECTORY"
}

if [[ $# -ne 1 ]]; then
  usage
  exit 2
fi

target=$1

if [[ -z "$target" ]]; then
  echo "Error: target directory cannot be empty." >&2
  exit 2
fi

if [[ ! -d "$target" ]]; then
  echo "Error: target directory does not exist: $target" >&2
  exit 1
fi

if [[ ! -w "$target" ]]; then
  echo "Error: target directory is not writable: $target" >&2
  exit 1
fi

echo "Deployment pre-check passed."
echo "Target: $(realpath "$target")"
echo "Mode: DRY RUN — no files or services will be changed."
echo "Next step in a real deployment would be to copy validated build artifacts."
