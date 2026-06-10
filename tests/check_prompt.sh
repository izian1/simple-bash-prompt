#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# shellcheck source=/dev/null
source "${repo_root}/prompt.bash"

failures=0

check() {
  local label="$1"
  local expected="$2"
  local actual="$3"
  if [[ "${actual}" != "${expected}" ]]; then
    printf 'FAIL %s: expected %s, got %s\n' "${label}" "${expected}" "${actual}"
    failures=$((failures + 1))
  else
    printf 'ok %s\n' "${label}"
  fi
}

PROMPT_TIME_FORMAT='%H'
PROMPT_DIR_STYLE='basename'
PROMPT_SHOW_EXIT=1
PROMPT_LAST_STATUS=0

check "time format" "$(date +%H)" "$(__prompt_now)"
check "directory basename" "${repo_root##*/}" "$(__prompt_dir)"
check "status hidden" "" "$(__prompt_status)"

PROMPT_LAST_STATUS=7
check "status shown" " [7]" "$(__prompt_status)"

__prompt_render
case "${PS1}" in
  *"[$(date +%H)]"*)
    printf 'ok rendered time\n'
    ;;
  *)
    printf 'FAIL rendered time\n'
    failures=$((failures + 1))
    ;;
esac

if (( failures > 0 )); then
  exit 1
fi

printf 'all prompt checks passed\n'
