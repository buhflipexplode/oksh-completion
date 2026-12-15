# SPDX-License-Identifier: 0BSD
# Propagate system kshrc to non-login interactive terminals (foot, st, etc.)
# and load completions once in interactive oksh/sh login shells.

export ENV="${ENV:-/etc/ksh.kshrc}"

case "$-" in
*i*)
	if [ -n "${OKSH_VERSION:-${KSH_VERSION:-}}" ] &&
	   [ -z "${_OKSH_COMPLETION_LOADED:-}" ] &&
	   [ -r /usr/share/oksh-completion/oksh_completion ]; then
		. /usr/share/oksh-completion/oksh_completion
	fi
	;;
esac
