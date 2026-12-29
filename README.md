# dots

Personal dotfiles for a Wayland desktop built on [Umbriel](https://docs.noctalia.dev/umbriel/) (compositor) and [Noctalia](https://docs.noctalia.dev/noctalia/) (desktop shell).

The previous Hyprland + Waybar + Rofi setup is preserved at the `v1` tag.

## What's included

| Directory | App |
|-----------|-----|
| `umbriel/` | Umbriel compositor |
| `noctalia/` | Noctalia shell: bar, launcher, notifications, wallpaper, lock screen |
| `ghostty/` | Terminal emulator |
| `nvim/` | Neovim config |
| `fish/` | Fish shell config and functions |
| `fastfetch/` | System info display |
| `fontconfig/` | Font fallback rules |

## Setup

Uses [GNU Stow](https://www.gnu.org/software/stow/) to symlink configs into place.

```bash
git clone <repo-url> ~/dots
cd ~/dots
stow umbriel noctalia ghostty nvim fish fastfetch fontconfig
```

Each directory is structured so stow symlinks it relative to `$HOME` (e.g. `umbriel/.config/umbriel/` becomes `~/.config/umbriel/`).

Then log out and pick the Umbriel session. After editing its config, check it with `umbriel config validate`.

### Noctalia plugins

Enabled plugins are listed in `noctalia/.config/noctalia/config.toml`, but may need downloading once on a new machine. From inside the session, run:

```bash
noctalia msg plugins enable lfdominguez/claude-sessions
```

[Claude Sessions](https://noctalia.dev/plugins/community/claude-sessions) shows Claude Code sessions and plan usage in the bar. It needs `jq` and `curl`.

The bar layout and widgets live in `bar.toml`, next to `config.toml`. Check both with `noctalia config validate`.

## Dependencies

```bash
# Desktop
sudo pacman -S umbriel noctalia ghostty stow jq curl

# Shell, editor and tools
sudo pacman -S fish neovim fastfetch luciole btop wiremix signal-desktop

# Screenshots
sudo pacman -S grim slurp swappy

# Fonts
sudo pacman -S ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji
```

Also needed, from the AUR (or the CachyOS repos where available): `python-pywal16` and `zen-browser-bin`.

## Keybindings

The main ones; `Super + /` shows the full list.

| Binding | Action |
|---------|--------|
| `Super + Return` | Terminal (ghostty) |
| `Super + Space` | App launcher |
| `Super + Shift + X` | Control center |
| `Super + ,` | Noctalia settings |
| `Super + E` | File manager (luciole) |
| `Super + Shift + B` | Browser (zen-browser) |
| `Super + Shift + G` | Signal |
| `Super + Q` | Close window |
| `Super + T` | Toggle float |
| `Super + F` | Toggle fullscreen |
| `Super + O` | Overview |
| `Super + Shift + W` | Random wallpaper |
| `Super + Ctrl + A` | Audio mixer (wiremix) |
| `Super + Ctrl + T` | System monitor (btop) |
| `Super + Ctrl + L` | Lock screen |
| `Super + Shift + M` | Quit session |
| `Super + 0-9` | Switch workspace |
| `Super + Shift + 0-9` | Move window to workspace |
| `Super + S` | Toggle scratchpad |
| `Print` | Screenshot (grim + slurp + swappy) |

## Theming

Colors come from the wallpaper. Change it with `Super + Shift + W` (random) or the wallpaper widget in the bar. On every change:

1. Noctalia recolors itself and Umbriel (by generating `~/.config/umbriel/noctalia.toml`, ignored by git).
2. The `wallpaper_changed` hook in `noctalia/.config/noctalia/config.toml` runs [pywal](https://github.com/eylles/pywal16) on the same image for Ghostty and Neovim.
