#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=/dev/null
source "${repo_root}/prompt.bash"

PROMPT_TIME_FORMAT='%H:%M'
PROMPT_DIR_STYLE='basename'
PROMPT_SHOW_EXIT=1

__prompt_load_config "${repo_root}/does-not-exist.yml"

if [[ "${PROMPT_TIME_FORMAT}" != '%H:%M' ]]; then
  printf 'time format changed unexpectedly\n'
  exit 1
fi
if [[ "${PROMPT_DIR_STYLE}" != 'basename' ]]; then
  printf 'directory style changed unexpectedly\n'
  exit 1
fi
if [[ "${PROMPT_SHOW_EXIT}" != '1' ]]; then
  printf 'exit marker setting changed unexpectedly\n'
  exit 1
fi
printf 'missing config fallback ok\n'
