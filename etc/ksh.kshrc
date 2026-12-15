# SPDX-License-Identifier: 0BSD
# System-wide interactive initialization for oksh (/bin/sh) on Curve Linux.

case "$-" in
*i*)
	if [ -n "${OKSH_VERSION:-${KSH_VERSION:-}}" ]; then
		if [ -z "${_OKSH_COMPLETION_LOADED:-}" ] &&
		   [ -r /usr/share/oksh-completion/oksh_completion ]; then
			. /usr/share/oksh-completion/oksh_completion
		fi
		if [ -z "${_OKSH_KSHRC_USER_DONE:-}" ] &&
		   [ -n "${HOME:-}" ] && [ -r "$HOME/.kshrc" ]; then
			_OKSH_KSHRC_USER_DONE=1
			. "$HOME/.kshrc"
		fi
	fi
	;;
esac
