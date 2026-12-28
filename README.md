# ghostty-config

![Ghostty](https://img.shields.io/badge/Ghostty-1.4.0-938aa9?style=flat-square) ![macOS](https://img.shields.io/badge/macOS-7fb4ca?style=flat-square&logo=apple&logoColor=white) ![Theme](https://img.shields.io/badge/theme-Kanso_Zen-87a987?style=flat-square)

![Illustration of the setup: tabs, splits, glow background and cursor trail](assets/hero.svg)

<sub>Illustration, not a screenshot.</sub>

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

![Split shortcuts](assets/splits.svg)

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

## Colors

![Kanso Zen palette](assets/palette.svg)

## Worth knowing

- `clipboard-paste-protection = false`: no warning before pasting risky multi-line text. Remove the line to get the warning back.
- `confirm-close-surface = false`: closing a tab does not ask, even with a process running.
- `copy-on-select = clipboard`: selecting text overwrites the clipboard.
- Shaders animate constantly. To save battery, remove the `custom-shader` lines.
