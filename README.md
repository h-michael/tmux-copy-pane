# tmux-copy-pane

Copy the entire content of a tmux pane to the system clipboard.

Unlike [tmux-yank](https://github.com/tmux-plugins/tmux-yank) which copies selected text in copy mode, this plugin copies the full visible output of a pane (optionally including scrollback history) in a single keystroke.

## Key bindings

- `prefix + g` -- copy the entire visible area to clipboard
- `prefix + G` -- enter copy-pane menu:
  - `n` -- include N lines of scrollback (history above the visible area)
  - `h` -- copy only the top N lines of the visible area (head)
  - `t` -- copy only the bottom N lines of the visible area (tail)

## Installation

### with [TPM](https://github.com/tmux-plugins/tpm) (recommended)

Add to your `tmux.conf`:

```tmux
set -g @plugin 'h-michael/tmux-copy-pane'
```

Press `prefix + I` to install.

### Manual

Clone the repo and source the plugin in your `tmux.conf`:

```sh
git clone https://github.com/h-michael/tmux-copy-pane.git ~/.tmux/plugins/tmux-copy-pane
```

```tmux
run-shell ~/.tmux/plugins/tmux-copy-pane/tmux-copy-pane.tmux
```

Reload tmux:

```sh
tmux source-file ~/.config/tmux/tmux.conf
```

## Configuration

### Custom key bindings

```tmux
set -g @copy-pane-key "g"              # default: g
set -g @copy-pane-menu-key "G"         # default: G
```

## Clipboard backends

The clipboard provider is auto-detected in the following order:

| Provider | Platform |
|----------|----------|
| `wl-copy` | Wayland |
| `pbcopy` | macOS |
| `xclip` | X11 |
| `xsel` | X11 |
| `clip.exe` | WSL |
| `/dev/clipboard` | Cygwin / MSYS2 |
| OSC 52 | Fallback for any terminal with OSC 52 support |

If none of the platform-specific commands are found, [OSC 52](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html#h3-Operating-System-Commands) escape sequence is used as a fallback. Most modern terminals support this (Ghostty, iTerm2, Alacritty, kitty, etc.). Requires `set -s set-clipboard on` in tmux (tmux 3.2+).

## CLI usage

The script can also be used directly from the command line:

```
tmux-copy-pane [-t target] [-n lines] [-l lines] [-f lines] [-h]
```

| Option | Description |
|--------|-------------|
| `-t TARGET` | Target pane (default: current pane) |
| `-n LINES` | Include N lines of scrollback (lines above the visible area) |
| `-l LINES` | Copy only the bottom N lines of the visible area |
| `-f LINES` | Copy only the top N lines of the visible area |
| `-h` | Show help |

By default, copies the entire visible area of the pane.

Examples:

```sh
tmux-copy-pane              # Copy the visible area
tmux-copy-pane -n 500       # Copy the visible area + 500 lines of history above it
tmux-copy-pane -l 20        # Copy the bottom 20 lines of the visible area
tmux-copy-pane -f 10        # Copy the top 10 lines of the visible area
tmux-copy-pane -t %3        # Copy from pane %3 instead of the current pane
```

## Requirements

- tmux
- Must be run inside a tmux session

## License

[MIT](LICENSE)
