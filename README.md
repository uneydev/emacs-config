# Emacs config

An Emacs configuration with the dark **gruber-darker** theme, for Windows, Linux and macOS.

This config is inspired by [Tsoding](https://github.com/rexim/dotfiles).

## Requirements

- Emacs (tested with 31.1 on Windows)
- Git
- An internet connection for the first start (packages are downloaded from GNU ELPA, NonGNU ELPA and MELPA)
- Linux only: the [Iosevka](https://github.com/be5invis/Iosevka) font. Windows uses Consolas, which is already installed.

The Linux and macOS installations have not been tested on real Linux or macOS systems yet.

## Install on Windows

The installer installs the latest Emacs and Git with `winget` if they are missing.

To clone the repository you need Git. If you do not have it yet, run this and open a new terminal:

```powershell
winget install Git.Git
```

Clone the repository and run the installer:

```powershell
git clone https://github.com/uneydev/emacs-config.git
```

```powershell
powershell -ExecutionPolicy Bypass -File .\emacs-config\install.ps1
```

The files go to `%APPDATA%`, or to `%HOME%` if that variable is set. An existing Emacs is not upgraded.

## Install on Linux

The installer installs Emacs and Git with `apt-get`, `dnf` or `pacman` if they are missing. You get the version your distribution ships, which may be older than the latest release.

Clone the repository (install Git first if `git` is not found) and run the installer:

```bash
git clone https://github.com/uneydev/emacs-config.git
sh emacs-config/install.sh
```

The files go to your home directory.

## Install on macOS

You need [Homebrew](https://brew.sh). The installer installs Emacs and Git with it if they are missing.

Clone the repository (macOS may first offer to install its command line tools, which include Git) and run the installer:

```bash
git clone https://github.com/uneydev/emacs-config.git
sh emacs-config/install.sh
```

The files go to your home directory. The config sets no font on macOS, so Emacs uses its default.

## What gets installed

| Path | Content |
|---|---|
| `.emacs` | main configuration |
| `.emacs.rc/` | package setup, general settings, Org mode, autocommit |
| `.emacs.local/` | additional language modes |
| `.emacs.snippets/` | code snippets (yasnippet) |
| `.emacs.custom.el` | settings written by Emacs Customize |

Existing files with these names are moved to an `emacs-backup-<date>` folder first.

To update later, run `git pull` inside the repository and run the installer again.

## How to read the shortcuts

| Notation | Meaning |
|---|---|
| `C` | Ctrl |
| `M` | Meta, which is the Alt key (Option on macOS) |
| `S` | Shift |
| `C-x C-s` | hold Ctrl, press `x`, then `s` |
| `C-x b` | press Ctrl+`x`, release Ctrl, press `b` |

**`C-g` cancels almost everything.** `q` closes views such as help, the file list or Magit.

## Shortcuts

### Start and quit

| Keys | Action |
|---|---|
| `C-x C-c` | quit Emacs (confirm with `y`) |
| `M-x` | run any command by name |
| `C-g` | cancel |

### Files

| Keys | Action |
|---|---|
| `C-x C-f` | open a file; a new name creates a new file |
| `C-j` | while opening: use exactly what you typed, not the first suggestion |
| `C-x C-s` | save |
| `C-x C-w` | save as |
| `C-x d` | browse a folder (`Enter` opens, `^` goes up, `q` closes) |

### Buffers and windows

A buffer is an open file or view. A window is a part of the screen.

| Keys | Action |
|---|---|
| `C-x b` | switch buffer |
| `C-x k` | close buffer |
| `C-x 2` / `C-x 3` | split below / to the right |
| `Shift` + arrow keys | move between windows |
| `C-x 0` | close this window |
| `C-x 1` | close all other windows |

### Moving and editing

| Keys | Action |
|---|---|
| `C-a` / `C-e` | start / end of line |
| `M-f` / `M-b` | forward / back one word |
| `C-Space` | start a selection |
| `M-w` / `C-w` / `C-y` | copy / cut / paste |
| `C-k` | cut to the end of the line |
| `C-x u` | undo |
| `C-,` | duplicate line |
| `M-p` / `M-n` | move line up / down |

### Search and replace

| Keys | Action |
|---|---|
| `C-s` / `C-r` | search forward / backward; press again for the next match |
| `Enter` | leave the search and stay at the match |
| `C-g` | cancel the search and go back |
| `M-%` | replace: `y` yes, `n` no, `!` all, `q` stop |

### Multiple cursors

Select a word first.

| Keys | Action |
|---|---|
| `C->` | add the next match |
| `C-<` | add the previous match |
| `C-c C-<` | add all matches |
| `Enter` or `C-g` | back to one cursor |

### Git with Magit

| Keys | Action |
|---|---|
| `C-c m s` | open Git status |
| `C-c m l` | open Git log |
| `s` / `u` | stage / unstage |
| `c c` | write a commit message |
| `C-c C-c` / `C-c C-k` | finish / abort the commit |
| `P p` / `F p` | push / pull |
| `q` | close Magit |

### Help

| Keys | Action |
|---|---|
| `C-h t` | tutorial |
| `C-h k`, then keys | explain what a shortcut does |
| `C-h f` | look up a function |

## Security note

`.emacs.custom.el` marks an autocommit snippet as safe under `safe-local-variable-values`. A repository with a matching `.dir-locals.el` can enable automatic commits without the usual Emacs warning, and pushes if you answer yes to "Sync the Agenda?". Delete that entry if you do not use the feature.
