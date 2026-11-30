# dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/). Each top-level directory is a package whose contents are symlinked into `$HOME`.

## Layout

```
dotfiles/
├── bash/          → ~/.bashrc
├── git/           → ~/.gitconfig
├── nvim/          → ~/.config/nvim/
├── herdr/         → ~/.config/herdr/
├── ssh/           → ~/.ssh/config  (keys stay local, not stowed)
├── .stowrc        # defaults: --target=~
└── Makefile
```

Inside a package, paths mirror the home directory (e.g. `nvim/.config/nvim/init.lua` → `~/.config/nvim/init.lua`).

## Usage

```bash
cd ~/dotfiles
make install      # symlink all packages into ~
make uninstall    # remove those symlinks
make restow       # re-link after moving files
make dry-run      # show what would change
```

Or with Stow directly:

```bash
stow bash git nvim herdr ssh
stow -D nvim          # unlink one package
stow -R herdr         # restow one package
```

## Adding a package

1. Create `packagename/` with home-relative paths inside it.
2. Add the name to `PACKAGES` in the `Makefile`.
3. Run `make install` (or `stow packagename`).
