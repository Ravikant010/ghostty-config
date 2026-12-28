# ghostty-config

My [Ghostty](https://ghostty.org) setup for macOS: Kanso Zen theme, animated glow background, cursor trail, tmux-like splits on Cmd.

Tested on Ghostty 1.4.0.

## Install

```sh
brew install --cask ghostty font-jetbrains-mono-nerd-font
[ -e ~/.config/ghostty ] && mv ~/.config/ghostty ~/.config/ghostty.bak
git clone https://github.com/ravikant010/ghostty-config.git ~/.config/ghostty
```

Restart Ghostty, or press `Cmd+Shift+,` to reload.

If something looks different, check `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty`: settings there override this config.

## Keys

| Key | Action |
|---|---|
| `Cmd+D` / `Cmd+Shift+D` | Split right / down |
| `Cmd+Alt+Arrows` | Move between splits |
| `Cmd+Shift+Arrows` | Resize split |
| `Cmd+Shift+Enter` | Zoom split |
| `Cmd+Shift+W` | Close split |
| `Cmd+T` / `Cmd+W` | New / close tab |
| `Cmd+Shift+[` / `]` | Previous / next tab |
| `Cmd+Shift+N` | New window, from any app (needs Accessibility permission) |
| `Cmd+K` | Clear screen |

## Worth knowing

- `clipboard-paste-protection = false`: no warning before pasting risky multi-line text. Remove the line to get the warning back.
- `confirm-close-surface = false`: closing a tab does not ask, even with a process running.
- `copy-on-select = clipboard`: selecting text overwrites the clipboard.
- Shaders animate constantly. To save battery, remove the `custom-shader` lines.
