# dotfiles

## Cool utilities

Handy tools that are easy to forget about.

| Tool | What it does | Example | Install |
|---|---|---|---|
| [fd](https://github.com/sharkdp/fd) | Fast, friendly `find`. Respects `.gitignore`, regex by default. | `fd '\.py$' src/` · `fd -e log -x rm` | `pacman -S fd` |
| [cliphist](https://github.com/sentriz/cliphist) | Clipboard history for Wayland. Bound to `$mod+Shift+v` in sway. See [docs/sway-tools.md](docs/sway-tools.md). | `cliphist list \| fuzzel --dmenu \| cliphist decode \| wl-copy` | `pacman -S cliphist wl-clipboard` |
| [mosh](https://mosh.org) | SSH that survives roaming, sleep and bad wifi, with local echo. Needs `mosh-server` on the remote too. | `mosh user@host` | `pacman -S mosh` |
| [keyd](https://github.com/rvaiya/keyd) | System-wide key remapping daemon (works on console, X and Wayland). Config: [dotconfig/keyd](dotconfig/keyd) → `/etc/keyd/default.conf` (capslock→esc, right ctrl/alt→pgdn/pgup). | `sudo keyd reload` · `sudo keyd monitor` | `pacman -S keyd && systemctl enable --now keyd` |
| [hyperfine](https://github.com/sharkdp/hyperfine) | Command-line benchmarking with warmup and stats. | `hyperfine --warmup 3 'fd x' 'find . -name "*x*"'` | `pacman -S hyperfine` |
| [httpie](https://httpie.io) | Human-friendly HTTP client (`http` / `https`). JSON by default. | `http POST :8080/api name=foo n:=3` · `https -a user api.example.com` | `uv tool install httpie` |

### Python CLI tools

Python tools are installed with `uv tool` instead of pacman, so they live in their own venvs
under `~/.local/share/uv/tools` and don't break on system Python upgrades.

```
uv tool list                 # what is installed
uv tool upgrade --all        # update them all
uv tool install <name>
```
