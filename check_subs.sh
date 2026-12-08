#!/usr/bin/env bash
set -euo pipefail

git config -f .gitmodules --get-regexp '\.path$' | while read -r key path; do
  subname="${key%.path}"
  url=$(git config -f .gitmodules --get "${subname}.url")
  if [ -z "$(git ls-files --stage "$path")" ]; then
    echo "Missing in index: $path ($url)"
  fi
done
