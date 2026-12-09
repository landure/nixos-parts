#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
set -euo pipefail

version='1.0.0'
script_version="skd v${version}"
script_name="${0##*/}"

usage() {
	cat <<EOF
${script_version}

skd is a comfortable UI for selecting a directory with a preview using eza.

Usage:

${script_name} [ -h | -? | --help ] [ -V | --version ] [ --pwd | -. ] [sk args] [--] [sk query]

Options:

* -h | -? | --help : Display this message.
* -V | --version   : Display version.
* --pwd | -.       : fdd arg: use current directory even inside a git repo.
* sk args          : skim (sk) flag arguments (starting with -).
* sk query         : initial skim (sk) filter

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

require-commands fdd sk eza

case "${1:-}" in
'-h' | '--help' | '-?')
	usage && exit 0
	;;
'-V' | '--version')
	echo "${script_version}" && exit 0
	;;
esac

dirs_arg=''
sk_args=()
while [[ ${#} -gt 0 && ${1} =~ ^- && ${1} != '--' ]]; do
	option="${1}"
	shift
	case "${option}" in
	--pwd | -.) dirs_arg='--pwd' ;;
	*) sk_args+=("${option}") ;;
	esac
done

[[ ${1:-} == '--' ]] && shift

exec sk --ansi --prompt='Dirs❯ ' --no-height \
	--bind='ctrl-p:toggle-preview' \
	--preview="eza --tree --color=always --level=2 {} | head -200" \
	--cmd="fdd${dirs_arg:+ ${dirs_arg}}" \
	"${sk_args[@]}" --query="${*}"
