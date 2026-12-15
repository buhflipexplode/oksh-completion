# SPDX-License-Identifier: 0BSD
# Copyright (C) 2026 by buhflipexplode <buhflipexplode@proton.me>

PREFIX ?= /usr
SYSCONFDIR ?= /etc
SHAREDIR ?= $(PREFIX)/share/oksh-completion
MANDIR ?= $(PREFIX)/share/man
LICENSEDIR ?= $(PREFIX)/share/licenses/oksh-completion
SH ?= oksh

.PHONY: all check install uninstall

all:

check:
	$(SH) -n etc/profile.d/oksh-completion.sh
	$(SH) -n etc/ksh.kshrc
	$(SH) -n share/oksh_completion
	if command -v mandoc >/dev/null 2>&1; then \
		mandoc -Tlint -Wwarning man/oksh-completion.7; \
	fi

install:
	install -Dm644 etc/profile.d/oksh-completion.sh \
		"$(DESTDIR)$(SYSCONFDIR)/profile.d/oksh-completion.sh"
	install -Dm644 etc/ksh.kshrc \
		"$(DESTDIR)$(SYSCONFDIR)/ksh.kshrc"
	install -Dm644 share/oksh_completion \
		"$(DESTDIR)$(SHAREDIR)/oksh_completion"
	install -Dm644 man/oksh-completion.7 \
		"$(DESTDIR)$(MANDIR)/man7/oksh-completion.7"
	install -Dm644 LICENSE \
		"$(DESTDIR)$(LICENSEDIR)/LICENSE"

uninstall:
	rm -f "$(DESTDIR)$(SYSCONFDIR)/profile.d/oksh-completion.sh" \
		"$(DESTDIR)$(SYSCONFDIR)/ksh.kshrc" \
		"$(DESTDIR)$(SHAREDIR)/oksh_completion" \
		"$(DESTDIR)$(MANDIR)/man7/oksh-completion.7" \
		"$(DESTDIR)$(LICENSEDIR)/LICENSE"
