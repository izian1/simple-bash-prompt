#!/usr/bin/env bash
# Source from ~/.bashrc to enable the two-line prompt.

PROMPT_MODULE="${HOME}/.config/simple-bash-prompt/prompt.bash"

if [[ -r "${PROMPT_MODULE}" ]]; then
  # shellcheck source=/dev/null
  source "${PROMPT_MODULE}"
  __prompt_enable
fi
