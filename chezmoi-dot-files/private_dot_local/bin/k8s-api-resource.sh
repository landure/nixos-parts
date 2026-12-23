#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
# Name: k8s-api-resource
# Version: 1.0.0
# License: GPL-3.0-or-later
# Author: Pierre-Yves Landuré (@landure)
# Description: Interactive Kubernetes API resource picker with skim.

set -euo pipefail

version='1.0.0'

script_version="k8s-api-resource v${version}"
script_name="${0##*/}"

function usage() {
	cat <<EOF
${script_version}

k8s-api-resource shows Kubernetes API resources with an interactive skim filter.

Usage:

${script_name} [ -h | -? | --help ] [ -V | --version ] [kubectl args] [--] [query]

Options:

* -h | -? | --help : Display this message.
* -V | --version   : Display version.
* kubectl args     : kubectl/kubecolor arguments (for example: --api-group=apps).
* query            : initial skim filter (first non-dash arg starts query).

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
		command -v "${cmd}" >/dev/null 2>&1 ||
			die "missing command: ${cmd}"
	done
}

require-commands kubecolor sk

case "${1:-}" in
'-h' | '--help' | '-?')
	usage && exit 0
	;;
'-V' | '--version')
	echo "${script_version}" && exit 0
	;;
esac

kube_args=()
query=''

while [[ ${#} -gt 0 ]]; do
	case "${1}" in
	--)
		shift
		query="${*}"
		break
		;;
	-*)
		kube_args+=("${1}")
		;;
	*)
		query="${*}"
		break
		;;
	esac
	shift
done

sk --ansi --prompt='api-resource❯ ' --no-height \
	--header-lines=1 \
	--cmd="kubecolor ${kube_args[*]} api-resources" \
	--preview="kubecolor --force-colors ${kube_args[*]} get {1}" \
	--preview-window='right:60%:nowrap' \
	--output-format='{1}' \
	--query="${query}"
