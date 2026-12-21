# Sway tools: launcher, clipboard history, snippets, maximize

Reference for the fuzzel / cliphist / snippet / maximize setup in `.i3/config` (the sway config).

## Keys

| Key | Action |
|---|---|
| `$mod+d` | App launcher (fuzzel) |
| `$mod+Shift+v` | Clipboard history: pick an entry, it goes back on the clipboard |
| `$mod+i` | Snippet: pick one, it is typed into the focused window |
| `$mod+Shift+i` | Snippet: pick one, it is copied to the clipboard |
| `$mod+Shift+f` | Maximize toggle: fill the workspace, keep the bar, float above other windows |

## Install

```
sudo pacman -S fuzzel cliphist wtype wl-clipboard
ln -s ~/dotfiles/dotconfig/fuzzel ~/.config/fuzzel
ln -s ~/dotfiles/snippets        ~/.config/snippets
ln -s ../dotfiles/bin/snippet    ~/bin/snippet
ln -s ../dotfiles/bin/sway-maximize ~/bin/sway-maximize
```

## fuzzel (launcher)

- Config: `dotconfig/fuzzel/fuzzel.ini`
- Colors come from pywal/wpg. The template `dotconfig/wal/templates/fuzzel-colors` is
  rendered to `~/.cache/wal/fuzzel-colors` on each wallpaper change, and `fuzzel.ini`
  includes it. Fuzzel colors are `RRGGBBAA` without `#`, hence `{colorN.strip}` in the template.
- `fuzzel --dmenu` reads lines on stdin and prints the chosen one, which is what the
  clipboard and snippet pickers use.

## cliphist (clipboard history)

Wayland clipboard content belongs to the app that copied it and is gone when that app
closes or something new is copied. cliphist keeps a history.

```
wl-paste --watch cliphist store                          # record every copy (started by sway)
cliphist list | fuzzel --dmenu | cliphist decode | wl-copy   # pick one back ($mod+Shift+v)
```

- Two watchers start at login: one for text, one for images.
  They are `exec` lines, so they start at **login**, not on `swaymsg reload`.
- History is stored in `~/.cache/cliphist/db` and survives reboots.
- Duplicates are moved to the top rather than stored twice. Default limit is 750 entries
  (`cliphist store -max-items N` to change).

| Command | Does |
|---|---|
| `cliphist list` | Show history, newest first |
| `cliphist list \| fuzzel --dmenu \| cliphist delete` | Delete one entry |
| `cliphist delete-query "text"` | Delete entries matching text |
| `cliphist wipe` | Clear all history |

**Secrets:** everything copied lands on disk in plain text. Password managers that mark
copies as sensitive (KeePassXC, Bitwarden/rbw, pass) are skipped; a password copied by
hand from a terminal or file is not. Remove it with `delete-query` or `wipe`.

**Empty list?** Check the watchers are running: `pgrep -af 'cliphist store'`.
If not, log out and back in, or start them by hand:

```
setsid -f wl-paste --type text  --watch cliphist store
setsid -f wl-paste --type image --watch cliphist store
```

## Snippets

Script: `bin/snippet`. Snippets: `snippets/` (linked as `~/.config/snippets`).

One file per snippet. The path relative to `snippets/` is the menu label.

```
snippets/
├── dates/          # executable: run each time, stdout is the snippet
│   ├── iso               2026-10-22
│   ├── iso-time          2026-10-22 12:26
│   ├── filename-stamp    20261022_122633
│   └── utc-iso8601       2026-10-22T10:26:33Z
├── git/            # plain text: used as-is
│   ├── log-graph
│   ├── amend-no-edit
│   └── push-force-safe
└── shell/
    ├── disk-usage-here
    └── user-journal-follow
```

Rules:

- **Plain file** → its contents are the snippet.
- **Executable file** → it is run and its output is the snippet. Use this for anything that
  changes: dates, current git branch, a fresh UUID, etc.
- **Subdirectories** become label prefixes (`git/…`). fuzzel matches anywhere in the label,
  so typing `amend` finds `git/amend-no-edit`.
- Files and folders starting with `.` are ignored, so keep notes in a dotfile, not a README.
- A trailing newline is stripped, so single-line commands are typed without pressing Enter.
- New files show up immediately; nothing to reload.

Adding one:

```
echo 'kubectl get pods -A' > ~/.config/snippets/shell/all-pods

printf '#!/bin/sh\nuuidgen\n' > ~/.config/snippets/shell/uuid
chmod +x ~/.config/snippets/shell/uuid
```

CLI:

```
snippet          # pick, then type into focused window (wtype)
snippet --copy   # pick, then copy to clipboard (also lands in cliphist)
snippet --list   # print labels
```

`SNIPPET_DIR` overrides the snippet folder.

**Caveat:** typing sends newlines as Enter. A multi-line snippet typed into a terminal runs
line by line, so use `$mod+Shift+i` (copy) for those and paste instead.

## Maximize

Script: `bin/sway-maximize`, bound to `$mod+Shift+f`.

`$mod+f` (fullscreen) covers waybar. Maximize instead makes the window floating and sizes it to
the workspace area, which already excludes waybar and the gaps. Floating windows draw above
tiled ones, so the tiled layout underneath stays as it was. Press again to restore.

- A tiled window leaves a **placeholder** (a small foot terminal titled "maximized window
  placeholder") in its slot, hidden underneath. Without it, the neighbours would grow into the
  gap and the window would come back somewhere else. On restore, the window swaps back into the
  placeholder's slot and the placeholder closes, so the layout is exactly as before.
- The placeholder closes itself (within ~2s) if the maximized window is closed.
- A floating window goes back to its previous position and size (no placeholder needed).
- State is a hidden mark on the window (`_max`, or `_max:x:y:w:h` for floating windows), so
  restoring still works after moving the window to another workspace. See it with
  `swaymsg -t get_tree | jq '.. | .marks? // empty'`.
- foot rounds its size to whole character cells, so a maximized foot window can be a few
  pixels short of the edge. Other apps fill it exactly.
