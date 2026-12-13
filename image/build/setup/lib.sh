#!/usr/bin/env bash

zmk_sdk_path='/zmk'
zmk_sdk_cache='moergo-glove80-zmk-dev'
zmk_sdk_repo_url='https://github.com/moergo-sc/zmk'
zmk_sdk_repo_tag='ce69e85f585c724142aae37ddf8a7e019ff19e93'
user_src_path='/src'

# Error out.
fatal ()
{
	local ansi_error=$'\x1b[38;5;196m\x1b[1m' ansi_reset=$'\x1b[0m'

	printf '%s' "${ansi_error}[[ ERROR ]]$ansi_reset " >&2
	printf '%s\n' "$*" >&2
	exit 1
}
