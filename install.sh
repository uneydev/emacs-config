#!/usr/bin/env sh
# Installs this Emacs config on Linux. Existing files are moved to a backup folder.
set -eu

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
