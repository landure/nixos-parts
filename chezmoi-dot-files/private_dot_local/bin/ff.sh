#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
set -euo pipefail

version='1.0.0'
script_version="ff v${version}"
script_name="${0##*/}"

usage() {
	cat <<EOF
${script_version}

ff is a comfortable UI for selecting a file with a content preview using bat.

Usage:

${script_name} [ -h | -? | --help ] [ -V | --version ] [ --pwd | -. ] [fzf args] [--] [fzf query]

Options:

* -h | -? | --help : Display this message.
* -V | --version   : Display version.
* --pwd | -.       : fdf arg: use current directory even inside a git repo.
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

require-commands fdf fzf bat

case "${1:-}" in
'-h' | '--help' | '-?')
	usage && exit 0
	;;
'-V' | '--version')
	echo "${script_version}" && exit 0
	;;
esac

fdf_arg=''
fzf_args=()
while [[ ${#} -gt 0 && ${1} =~ ^- && ${1} != '--' ]]; do
	option="${1}"
	shift
	case "${option}" in
	--pwd | -.) fdf_arg='--pwd' ;;
	*) fzf_args+=("${option}") ;;
	esac
done

[[ ${1:-} == '--' ]] && shift

cmd=(fdf)
[[ -n ${fdf_arg} ]] && cmd+=("${fdf_arg}")

"${cmd[@]}" |
	exec fzf --ansi --prompt='Files❯ ' \
		--preview='bat --style=numbers --color=always --line-range :500 {}' \
		--preview-window='right:60%:wrap' \
		"${fzf_args[@]}" --query="${*}"
