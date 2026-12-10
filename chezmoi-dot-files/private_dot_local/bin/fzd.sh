#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
set -euo pipefail

version='1.0.0'
script_version="fzd v${version}"
script_name="${0##*/}"

usage() {
	cat <<EOF
${script_version}

fzd is a comfortable UI for selecting a directory with a preview using eza.

Usage:

${script_name} [ -h | -? | --help ] [ -V | --version ] [ --pwd | -. ] [fzf args] [--] [fzf query]

Options:

* -h | -? | --help : Display this message.
* -V | --version   : Display version.
* --pwd | -.       : fdd arg: use current directory even inside a git repo.
* fzf args         : fzf flag arguments (starting with -).
* fzf query        : initial fzf filter

EOF
}

error() {
	if command -v gum >/dev/null 2>&1; then
		gum log --level=error "${*}"
	else
		printf 'Error: %s\n' "${*}" >&2
	fi
}

die() {
	error "${@}"
	exit 1
}

require-commands() {
	for cmd in "${@}"; do
		command -v "${cmd}" >/dev/null 2>&1 || die "missing command: ${cmd}"
	done
}

require-commands fdd fzf eza

case "${1:-}" in
'-h' | '--help' | '-?')
	usage && exit 0
	;;
'-V' | '--version')
	echo "${script_version}" && exit 0
	;;
esac

fdd_arg=''
fzf_args=()
while [[ ${#} -gt 0 && ${1} =~ ^- && ${1} != '--' ]]; do
	option="${1}"
	shift
	case "${option}" in
	--pwd | -.) fdd_arg='--pwd' ;;
	*) fzf_args+=("${option}") ;;
	esac
done

[[ ${1:-} == '--' ]] && shift

cmd=(fdd)
[[ -n ${fdd_arg} ]] && cmd+=("${fdd_arg}")

"${cmd[@]}" |
	exec fzf --ansi --prompt='Dirs❯ ' \
		--preview='eza --tree --color=always --level=2 {} | head -200' \
		"${fzf_args[@]}" --query="${*}"
