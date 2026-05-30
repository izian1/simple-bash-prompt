#!/usr/bin/env bash
set -euo pipefail

target_dir="${HOME}/.config/simple-bash-prompt"
bashrc="${HOME}/.bashrc"
source_line='[ -r "$HOME/.config/simple-bash-prompt/bashrc-snippet.sh" ] && source "$HOME/.config/simple-bash-prompt/bashrc-snippet.sh"'

usage() {
  printf 'usage: %s [--dry-run]\n' "${0##*/}"
}

dry_run=0
case "${1:-}" in
  --dry-run)
    dry_run=1
    ;;
  "")
    ;;
  *)
    usage
    exit 2
    ;;
esac

if (( dry_run )); then
  printf 'would create %s\n' "${target_dir}"
  printf 'would copy prompt.bash, bashrc-snippet.sh, prompt.yml\n'
  printf 'would ensure source line in %s\n' "${bashrc}"
  exit 0
fi

mkdir -p "${target_dir}"
cp prompt.bash bashrc-snippet.sh prompt.yml "${target_dir}/"
touch "${bashrc}"

if ! grep -Fq 'simple-bash-prompt/bashrc-snippet.sh' "${bashrc}"; then
  printf '\n%s\n' "${source_line}" >> "${bashrc}"
fi

printf 'installed to %s\n' "${target_dir}"
