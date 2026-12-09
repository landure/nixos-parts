#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
set -euo pipefail

use_pwd=0
args=()
while [[ ${#} -gt 0 ]]; do
	case "${1}" in
	--pwd | -.)
		use_pwd=1
		shift
		;;
	-h | --help | '-?')
		echo "Usage: fdf [--pwd | -. ] [fd args]"
		exit 0
		;;
	--)
		shift
		args+=("${@}")
		break
		;;
	*)
		args+=("${1}")
		shift
		;;
	esac
done

if ((use_pwd)); then
	base="${PWD}"
else
	base="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi

base="$(realpath --relative-to="${PWD}" "${base}")"
exec fd --type 'f' --hidden --follow --exclude '.git' \
	--search-path "${base}" "${args[@]}"
