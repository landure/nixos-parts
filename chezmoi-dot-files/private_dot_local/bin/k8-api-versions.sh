#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
# Name: k8-api-versions
# Version: 1.0.0
# License: GPL-3.0-or-later
# Author: Pierre-Yves Landuré (@landure)
# Description: Interactive Kubernetes API versions picker with skim.

set -euo pipefail

version='1.0.0'

script_version="k8-api-versions v${version}"
script_name="${0##*/}"

function usage() {
	cat <<EOF
${script_version}

k8-api-versions shows Kubernetes API versions with an interactive skim filter.

Usage:

${script_name} [ -h | -? | --help ] [ -V | --version ] [kubectl args] [--] [query]

Options:

* -h | -? | --help : Display this message.
* -V | --version   : Display version.
* kubectl args     : kubectl/kubecolor arguments (for example: --context ctx).
* query            : initial skim filter (or pass after --).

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
		if [[ ${1} != *=* && ${#} -gt 1 && ${2} != -* && ${2} != -- ]]; then
			case "${1}" in
			-n | --namespace | --context | --kubeconfig | --cluster | --user | --server | -s | \
				--request-timeout | --token | --as | --as-uid | --as-group | --cache-dir | \
				--certificate-authority | --client-certificate | --client-key | --tls-server-name)
				shift
				kube_args+=("${1}")
				;;
			esac
		fi
		;;
	*)
		query="${query:+${query} }${1}"
		;;
	esac
	shift
done

exec sk --ansi --prompt='api-versions❯ ' --no-height \
	--cmd="kubecolor ${kube_args[*]} api-versions" \
	--query="${query}"
