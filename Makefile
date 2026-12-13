PREFIX ?= $(HOME)/.local

.PHONY: install uninstall check

install:
	PREFIX="$(PREFIX)" ./install.sh

uninstall:
	PREFIX="$(PREFIX)" ./uninstall.sh

check:
	python3 -m py_compile icon-theme-switcher
	bash -n install.sh uninstall.sh
