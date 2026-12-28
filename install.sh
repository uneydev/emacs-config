#!/usr/bin/env sh
# Installs this Emacs config on Linux and macOS. Existing files are moved to a backup folder.
set -eu

# Install Emacs and Git with the package manager if they are missing.
missing=""
command -v emacs >/dev/null 2>&1 || [ -d /Applications/Emacs.app ] || missing="emacs"
command -v git >/dev/null 2>&1 || missing="$missing git"

if [ -n "$missing" ]; then
    sudo=""
    [ "$(id -u)" -eq 0 ] || sudo="sudo"
    echo "Installing:" $missing
    # $missing is split into separate package names on purpose.
    if [ "$(uname -s)" = "Darwin" ]; then
        # macOS uses Homebrew, which must not run with sudo.
        if ! command -v brew >/dev/null 2>&1; then
            echo "Homebrew not found. Install it from https://brew.sh and run this script again." >&2
            exit 1
        fi
        for package in $missing; do
            if [ "$package" = "emacs" ]; then
                brew install --cask emacs-app
            else
                brew install "$package"
            fi
        done
    elif command -v apt-get >/dev/null 2>&1; then
        $sudo apt-get update
        $sudo apt-get install $missing
    elif command -v dnf >/dev/null 2>&1; then
        $sudo dnf install $missing
    elif command -v pacman >/dev/null 2>&1; then
        $sudo pacman -Syu --needed $missing
    else
        echo "No supported package manager found. Please install manually:" $missing >&2
        exit 1
    fi
else
    echo "Emacs and Git are already installed"
fi


source_dir=$(cd "$(dirname "$0")" && pwd)
backup="$HOME/emacs-backup-$(date +%Y%m%d-%H%M%S)"

for name in .emacs .emacs.rc .emacs.local .emacs.snippets .emacs.custom.el; do
    destination="$HOME/$name"
    if [ -e "$destination" ] || [ -L "$destination" ]; then
        mkdir -p "$backup"
        mv "$destination" "$backup/"
        echo "Backed up $name to $backup"
    fi
    cp -R "$source_dir/$name" "$destination"
    echo "Installed $name"
done

echo "Done. Start Emacs; the first start downloads the packages."
