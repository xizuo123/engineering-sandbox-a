#!/usr/bin/env bash
set -eu
export LC_ALL=C

if ! cmp -s VERSION <(grep -Ex '[1-9][0-9]*' VERSION) || [[ ! -s VERSION ]]; then
  printf '%s\n' 'VERSION must contain one positive integer and a trailing newline.' >&2
  exit 1
fi
if [[ $(wc -l < VERSION) -ne 1 ]]; then
  printf '%s\n' 'VERSION must contain exactly one line.' >&2
  exit 1
fi
