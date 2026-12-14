#!/bin/false

print_header "setting up macOS"

# Nerd Fonts live in the main homebrew/cask repo now (homebrew/cask-fonts is deprecated)
brew install --cask font-hack-nerd-font

brew install \
  asdf \
  bat \
  curlie \
  fzf \
  git-delta \
  lsd \
  neovim \
  zsh-autosuggestions \
  zsh-syntax-highlighting
# brew install --HEAD universal-ctags/universal-ctags/universal-ctags

# Symlinks

## config
# Link each app's folder into ~/.config individually: ~/.config often already
# exists (apps create it), and linking the whole directory would nest inside it.
mkdir -p "$HOME/.config"
for dir in ~/Stuff/dotfiles/.config/*/; do
  name=$(basename "$dir")
  target="$HOME/.config/$name"
  if [[ -e $target && ! -L $target ]]; then
    echo "Skipping .config/$name (already exists; move it aside to link it)"
  else
    echo "Linking .config/$name"
    ln -sfn "${dir%/}" "$target"
  fi
done
