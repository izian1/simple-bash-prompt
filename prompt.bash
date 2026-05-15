#!/usr/bin/env bash
# Two-line prompt: clock and directory on line one, command line below.

: "${PROMPT_TIME_FORMAT:=%H:%M}"
: "${PROMPT_DIR_STYLE:=basename}"
: "${PROMPT_SHOW_EXIT:=1}"
: "${PROMPT_LAST_STATUS:=0}"

__prompt_now() {
  date +"${PROMPT_TIME_FORMAT}"
}

__prompt_dir() {
  local path="${PWD}"
  local home="${HOME:-}"
  case "${PROMPT_DIR_STYLE}" in
    full)
      if [[ -n "${home}" && "${path}" == "${home}"* ]]; then
        printf '%s' "~${path#"${home}"}"
      else
        printf '%s' "${path}"
      fi
      ;;
    basename|*)
      printf '%s' "${path##*/}"
      ;;
  esac
}

__prompt_status() {
  if [[ "${PROMPT_SHOW_EXIT}" == "1" && "${PROMPT_LAST_STATUS}" -ne 0 ]]; then
    printf ' [%s]' "${PROMPT_LAST_STATUS}"
  fi
}

__prompt_capture_status() {
  PROMPT_LAST_STATUS=$?
  return 0
}

__prompt_load_config() {
  local file="${1:-${HOME:-}/.config/simple-bash-prompt/prompt.yml}"
  [[ -r "${file}" ]] || return 0
  local key value
  while IFS=':' read -r key value; do
    key="${key//[[:space:]]/}"
    value="${value//[[:space:]]/}"
    value="${value//\"/}"
    case "${key}" in
      time_format)
        PROMPT_TIME_FORMAT="${value}"
        ;;
      dir_style)
        PROMPT_DIR_STYLE="${value}"
        ;;
      show_exit)
        if [[ "${value}" == "true" ]]; then
          PROMPT_SHOW_EXIT=1
        else
          PROMPT_SHOW_EXIT=0
        fi
        ;;
    esac
  done < "${file}"
}

__prompt_render() {
  local stamp directory status
  stamp="$(__prompt_now)"
  directory="$(__prompt_dir)"
  status="$(__prompt_status)"
  PS1="\n[${stamp}] ${directory}${status}\n\$ "
}

__prompt_enable() {
  __prompt_load_config
  if [[ "${PROMPT_COMMAND:-}" != *"__prompt_capture_status"* ]]; then
    PROMPT_COMMAND="__prompt_capture_status${PROMPT_COMMAND:+; ${PROMPT_COMMAND}}"
  fi
  if [[ "${PROMPT_COMMAND:-}" != *"__prompt_render"* ]]; then
    PROMPT_COMMAND="${PROMPT_COMMAND}; __prompt_render"
  fi
  __prompt_render
}
