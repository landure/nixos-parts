#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
# Name: modparams
# Version: 1.0.0
# License: GPL-3.0-or-later
# Author: Pierre-Yves Landuré (@biapy)
# Description: Print loaded kernel module parameters in Markdown.

set -euo pipefail

version='1.0.0'

script_version="modparams v${version}"
script_name="${0##*/}"

usage() {
	cat <<EOF
${script_version}

modparams prints loaded modules parameters in Markdown format.
It uses ripgrep (rg) to filter the modules list.

Usage:
${script_name} [ -h | -? | --help ] [ -V | --version ] [rg args]

Options:

* -h | -? | --help : Display this message.
* -V | --version   : Display version.
* rg args          : Arguments passed to ripgrep to filter module names.

EOF
}

error() {
	if command -v gum >/dev/null 2>&1; then
		gum log --level=error "${*}"
	else
		printf 'Error: %s\n' "${*}" >&2
	fi
}

require-commands() {
	for cmd in "${@}"; do
		command -v "${cmd}" >/dev/null 2>&1 || {
			error "missing command: ${cmd}"
			exit 1
		}
	done
}

require-commands cut lsmod modinfo rg sed

case "${1:-}" in
'-h' | '--help' | '-?')
	usage && exit 0
	;;
'-V' | '--version')
	echo "${script_version}" && exit 0
	;;
esac

filter-loaded-modules() {
	if [[ ${#} -gt 0 ]]; then
		lsmod |
			{ rg "${@}" || [[ $? -eq 1 ]]; } |
			cut --delimiter=' ' --fields=1
		return 0
	fi

	cut --delimiter=' ' --fields=1 '/proc/modules'
}

print-module-markdown() {
	[[ ${#} -eq 1 ]] || return 1

	local module_name="${1}"

	echo "## \`${module_name}\` parameters"
	echo

	modinfo --parameters "${module_name}" |
		sed --expression='s/^/- /'

	echo
}

print-modules-markdown() {
	echo "# Loaded modules parameters"
	echo
	if [[ ${#} -gt 0 ]]; then
		# shellcheck disable=SC2016 # Backticks are literal Markdown.
		echo 'Filtered with these ripgrep (`rg`) options:'
		echo "\`rg ${*}\`"
		echo
	fi

	while read -r module_name; do
		print-module-markdown "${module_name}"
	done < <(filter-loaded-modules "${@}")
}

print-modules-markdown "${@}"
