# lilith-dotfiles

Minimalist Wayland desktop rice built around my fork of **[lilith](https://github.com/Shnyagotron/lilith)** (a suckless-style infinite/zoomable canvas Wayland compositor in pure C) on **Chimera Linux** (`musl`, `clang`, `dinit`, `oksh`).

Designed to run smoothly both on modern laptops (Ryzen 7 4800H + dual monitors) and very old low-RAM hardware (Intel Pentium T4300 + Intel GM45, 2 GB RAM).

## Demo

https://github.com/user-attachments/assets/568c3fc2-9916-476a-a33c-72f88000537f

https://github.com/user-attachments/assets/ccb3d978-e488-4dce-bd14-9f4557ea9833

## Features

- **Infinite / Zoomable Canvas per Monitor** with shared workspaces (`Win + 1..9`) across all screens
- **Multi-monitor support**: adaptive per-monitor status bar, hybrid window clipping (Niri-style edge clipping on pan/zoom + full multi-monitor spanning when stretched/drawn across screens), `Win + Alt + 1..9` monitor focus
- **Dynamic Daemonless Theming**: `theme-apply` extracts colors from static or video wallpapers into `~/.cache/lilith_colors` and live-reloads `lilith` bar & window borders via `SIGUSR1`
- **Smart Launcher (`wmenu-theme`)**: automatically detects TUI/terminal apps (via `.desktop` `Terminal=true` or ELF `NEEDED` library inspection) and opens them in your default terminal without hardcoding app lists
- **Hardware-aware Scripts**:
  - `mpvpaper-auto` — auto-detects Intel GM45 for GL overrides + `panscan=1.0` for 4:3 / 5:4 monitors
  - `rec-toggle` — auto-selects working VA-API DRM render node (or falls back to `libx264` / `mpeg2video` on 2-core CPUs) and prompts monitor selection via `slurp -o` when 2+ monitors are connected

## Software Stack

| Role | Software |
| --- | --- |
| Compositor | [lilith](https://github.com/Shnyagotron/lilith) (`wlroots-0.20`, `fcft`, `pixman-1`, XWayland) |
| Terminal | `foot` |
| File Manager | `yazi` (also used as XDG FileChooser via `xdg-desktop-portal-termfilechooser`) |
| Launcher | `wmenu` wrapped by `wmenu-theme` |
| Wallpapers | Built-in `lilith` wallpaper + `mpvpaper` + `swayimg --gallery` (`wallpick`) |
| Screenshots & Recording | `grim` + `slurp` (`shot`), `wf-recorder` (`rec-toggle`) |
| Clipboard | `wl-paste` + `cliphist` (`clip-pick`) |
| Music | `mpd` + `rmpc` |
| Monitor Layout | `wlr-randr` / `wdisplays` / `kanshi` |

## Repository Structure

```text
.
├── bin/                        # Installed to ~/.local/bin/
│   ├── clip-pick               # Clipboard history picker
│   ├── lilith-autostart        # Session autostart (D-Bus env, mpvpaper, cliphist, mpd)
│   ├── mpvpaper-auto           # Video wallpaper runner (GM45 fallback + panscan=1.0)
│   ├── rec-toggle              # Screen recorder (multi-monitor + auto VA-API/CPU)
│   ├── shot                    # Screenshot helper (full / area)
│   ├── theme-apply             # Extract palette from wallpaper -> ~/.cache/lilith_colors
│   ├── theme-toggle            # Toggle light/dark theme (bound to bar ◐ button)
│   ├── wallpick                # Wallpaper gallery picker (swayimg)
│   ├── wmenu-theme             # Themed wmenu + auto-terminal launcher (--run)
│   └── yazi-chooser            # Terminal file chooser wrapper
├── config/                     # Installed to ~/.config/
│   ├── btop/
│   ├── foot/
│   ├── gtk-3.0/
│   ├── mpd/mpd.conf
│   ├── xdg-desktop-portal/
│   ├── xdg-desktop-portal-termfilechooser/
│   └── yazi/
└── install.sh                  # Copies bin/ -> ~/.local/bin and config/ -> ~/.config
```

## Keybindings (Highlights)

| Shortcut | Action |
| --- | --- |
| `Win + T` / `RMB` on canvas | Open terminal (`foot`) |
| `Win + R` | App launcher (`wmenu-theme --run`) |
| `Win + W` | Firefox |
| `Win + V` | Clipboard history (`clip-pick`) |
| `Win + Q` | Close focused window |
| `Win + F` | Real fullscreen (`LyrFS`, pan/zoom locked) |
| `Win + Alt + F` | Fake fullscreen (app thinks fullscreen, stays on canvas) |
| `Win + Space` | Center & zoom to focused window |
| `Win + Alt + Space` | Toggle 95% working-area size (respects bar) |
| `Win + Tab` | Focus next window & center/zoom |
| `Win + Z` | Zoom to fit all windows on current monitor |
| `Win + = / -` or `Win + Scroll` | Zoom in / out |
| `LMB` drag on canvas / `Win + LMB` | Pan canvas |
| `Win + Shift + LMB / RMB` | Move / resize window |
| `Win + 1..9` | Switch shared workspace across all monitors |
| `Win + Alt + 1..9` | Focus monitor N (left-to-right) |
| `Win + Alt + Shift + 1..9` | Move window to monitor N |
| `Win + Shift + W` | Pick wallpaper (`wallpick`) |
| `Print` / `Win + Shift + S` | Screenshot (full / area) |
| `Win + Shift + R` / `Win + Alt + R` | Screen recording (monitor / area) |
| `Win + B` | Toggle bar |

## Installation

### 1. Install required packages

#### Chimera Linux (`main` + `user` repo)

Enable the `user` repo first (`yazi`, `cliphist`, `rmpc`, `btop`, `fonts-nerd-symbols-only` live there):

```sh
doas apk add chimera-repo-user && doas apk update
doas apk add foot yazi wmenu swayimg mpv ffmpeg python \
  grim slurp wf-recorder wl-clipboard cliphist \
  mpd rmpc btop wireplumber brightnessctl \
  xdg-desktop-portal xdg-desktop-portal-wlr \
  wlr-randr kanshi wdisplays libva-utils \
  fonts-nerd-symbols-only fonts-font-awesome-otf \
  firefox
```

Optional / built from source (not in Chimera repos):
- `mpvpaper` (for video wallpapers via `mpvpaper-auto`)
- `xdg-desktop-portal-termfilechooser` (for `foot` + `yazi` file picker)
- `tty-clock` (optional terminal clock)
- Telegram Desktop via Flatpak (`flatpak install flathub org.telegram.desktop`)

#### Arch-based (Arch, EndeavourOS, CachyOS, Artix)

Official repos:
```sh
sudo pacman -S --needed foot yazi wmenu swayimg mpv ffmpeg python \
  grim slurp wf-recorder wl-clipboard cliphist \
  mpd rmpc btop wireplumber brightnessctl \
  xdg-desktop-portal xdg-desktop-portal-wlr \
  wlr-randr kanshi wdisplays libva-utils \
  ttf-nerd-fonts-symbols otf-font-awesome \
  firefox telegram-desktop
```

AUR (`yay` or `paru`):
```sh
yay -S --needed mpvpaper xdg-desktop-portal-termfilechooser tty-clock
```

### 2. Install dotfiles and scripts

```sh
git clone https://github.com/Shnyagotron/lilith-dotfiles ~/src/lilith-dotfiles
cd ~/src/lilith-dotfiles && ./install.sh
```

Make sure `~/.local/bin` is in your `$PATH`.

### 3. Build and install `lilith`

```sh
git clone https://github.com/Shnyagotron/lilith ~/src/lilith
cd ~/src/lilith && make clean && make
doas make install   # or: sudo make install
```
