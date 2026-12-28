# Tinycast

[Tinycast](https://tinycast.dev/) (macOS only) is used for app launching and
window management. It replaces Raycast, which became too bloated in 2.x.

## Setup

```bash
brew install --cask tinycast
stow tinycast
```

Then, in Tinycast's settings:

1. **Backup → Settings File**: turn on **Sync settings file** and choose
   **Import** (not **Replace**, which overwrites the file in this repo).
2. Grant **Accessibility** access when asked; window management needs it.

Changes made in the app are written to `settings.json`, so they show up in
`git diff`. The file excludes snippets, quicklinks, notes and custom commands,
but it can name installed apps. Check the diff before committing, since this
repo is public.

## Global Hotkey

| Key | Action |
|-----|--------|
| `Cmd+Space` | Open Tinycast |

If Spotlight opens instead, turn off its shortcut in **System Settings →
Keyboard → Keyboard Shortcuts → Spotlight**.

## Window Management

| Key | Action |
|-----|--------|
| `Alt+m` | Maximize |
| `Alt+c` | Center (without resizing) |
| `Alt+h` | Left half |
| `Alt+l` | Right half |
| `Alt+k` | Top half |
| `Alt+j` | Bottom half |
| `Alt+Shift+h` | Move left |
| `Alt+d` | Next display |
| `Alt+Shift+d` | Previous display |

GNOME equivalents (same keys, except "Move left", and displays are `Alt+d` up /
`Alt+Shift+d` down for stacked monitors) are applied by
[`gnome/keybindings.sh`](../gnome/keybindings.sh), using the Tiling Assistant
extension for halves and gapped maximize.
