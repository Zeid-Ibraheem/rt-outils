# rt-outils — installation des outils.
#
#   make install            copie les outils dans $(PREFIX)/bin
#   make link               crée des liens vers le dépôt (un git pull met à jour)
#   make uninstall          retire ce que install ou link ont posé
#   make check              vérifie la syntaxe (et shellcheck s'il est installé)
#
# PREFIX vaut ~/.local par défaut (sans sudo).
# Pour tout le système : sudo make install PREFIX=/usr/local

PREFIX ?= $(HOME)/.local
BINDIR := $(PREFIX)/bin
TOOLS  := $(notdir $(wildcard bin/*))

.PHONY: install link uninstall check list

install:
	install -d "$(BINDIR)"
	install -m 755 $(addprefix bin/,$(TOOLS)) "$(BINDIR)/"
	@echo "Installé dans $(BINDIR) : $(TOOLS)"

link:
	install -d "$(BINDIR)"
	@for t in $(TOOLS); do ln -sfn "$(CURDIR)/bin/$$t" "$(BINDIR)/$$t"; done
	@echo "Liens créés dans $(BINDIR) : $(TOOLS)"

uninstall:
	@for t in $(TOOLS); do rm -f "$(BINDIR)/$$t"; done
	@echo "Retiré de $(BINDIR) : $(TOOLS)"

check:
	@for t in bin/*; do bash -n "$$t" && echo "syntaxe OK : $$t"; done
	@if command -v shellcheck >/dev/null; then shellcheck -S warning bin/*; \
	 else echo "shellcheck absent : seule la syntaxe a été vérifiée"; fi

list:
	@echo $(TOOLS)
