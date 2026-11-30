# GNU Stow helpers for ~/dotfiles
# Usage: make install | uninstall | restow | dry-run

STOW     ?= stow
PACKAGES ?= bash git nvim herdr ssh

.PHONY: install uninstall restow dry-run list

install:
	$(STOW) $(PACKAGES)

uninstall:
	$(STOW) -D $(PACKAGES)

restow:
	$(STOW) -R $(PACKAGES)

dry-run:
	$(STOW) -n -v $(PACKAGES)

list:
	@printf '%s\n' $(PACKAGES)
