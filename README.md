# Dotfiles

adapted from https://github.com/adamhollett/dotfiles

## Installation

The scripts expect the repo to live at `~/Stuff/dotfiles` (symlink paths are hardcoded).

    mkdir -p ~/Stuff
    git clone git@github.com:dmee3/dotfiles.git ~/Stuff/dotfiles
    cd ~/Stuff/dotfiles
    ./setup.sh

On a fresh Mac, `git` comes from the Xcode Command Line Tools: the first `git` call prompts
you to install them (or run `xcode-select --install` first). If SSH keys aren't set up yet,
clone over HTTPS instead (`https://github.com/dmee3/dotfiles.git`).

`setup.sh` will:

1. Symlink the dotfiles (`.gitconfig`, `.zshrc`, `.zprofile`, `.vimrc`, etc.) into `~`
2. Install [Homebrew](https://brew.sh/) if it's missing, and load it into the running script
   (works on both Apple Silicon `/opt/homebrew` and Intel `/usr/local`)
3. Install the brew packages below (without stopping to confirm each one)
4. Symlink each folder in `.config` into `~/.config` (it skips any that already exist as real
   folders, so move those aside first if you want them linked)

You'll be asked for your password by the Homebrew installer on a fresh Mac. The script is safe
to re-run if something fails partway through. Open a new terminal tab afterwards to pick up the new shell config.

## Brew Dependencies
All of these should be handled by `setup.sh`
- [asdf](https://github.com/asdf-vm/asdf) (0.16+; `.zprofile` adds its shims to `PATH`)
- bat ([cat but better](https://github.com/sharkdp/bat))
- [curlie](https://github.com/rs/curlie)
- fzf ([Fuzzy Finder](https://github.com/junegunn/fzf))
- git-delta ([Delta](https://github.com/dandavison/delta))
- font-hack-nerd-font ([Nerd Font](https://github.com/ryanoasis/nerd-fonts#patched-fonts), from the main `homebrew/cask` repo) *Note: used by LSDeluxe*
- lsd ([LSDeluxe](https://github.com/Peltoche/lsd))
- [neovim](https://neovim.io/)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

## Troubleshooting

- **`brew: command not found` after a fresh install**: open a new terminal, or run
  `eval "$(/opt/homebrew/bin/brew shellenv)"`, then re-run `./setup.sh`.
- **`homebrew/cask-fonts was deprecated`**: that tap is gone; fonts install straight from
  `homebrew/cask`. Run `brew untap homebrew/cask-fonts` if an old machine still has it tapped.

## Vim Plugins

Vim plugins aren't installed by default, but plugins are referenced in the vimrc file and ready to be managed by Vim-Plug.
To begin, simply open vim and run `:PlugInstall` to download and install all plugins.

