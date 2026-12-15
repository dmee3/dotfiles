#!/usr/bin/env bash

set -eou pipefail

setup () {
  readonly DIR="$(dirname "$0")"

  . "${DIR}/shell/functions.sh"
  . "${DIR}/os/all.sh"

  # Install brew
  if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    echo
  fi

  # Make sure brew is on PATH for the rest of this script. A fresh install
  # doesn't modify the current shell, so load its environment ourselves.
  # Apple Silicon installs to /opt/homebrew, Intel to /usr/local.
  if ! command -v brew >/dev/null 2>&1; then
    for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
      if [[ -x $brew_bin ]]; then
        eval "$("$brew_bin" shellenv)"
        break
      fi
    done
  fi

  # Don't stop for a [y/n] confirmation before every brew install
  export HOMEBREW_NO_ASK=1

  # Determine which OS we are in and follow the corresponding script
  case $OSTYPE in
    darwin*) . "${DIR}/os/macos.sh" ;;
      msys*) . "${DIR}/os/windows.sh" ;;
          *) exit ;;
  esac
}

setup
