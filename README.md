<h1 align="center">🌙 Noxdots</h1>

Personal Linux workstation configuration for **openSUSE Tumbleweed**, **Hyprland** and **Noctalia**.

![openSUSE](https://img.shields.io/badge/openSUSE-Tumbleweed-9ece6a?style=flat-square&logo=opensuse)
![Hyprland](https://img.shields.io/badge/Hyprland-Wayland-7dcfff?style=flat-square&logo=hyprland)
![Noctalia](https://img.shields.io/badge/Shell-Noctalia-bb9af7?style=flat-square)
![Theme](https://img.shields.io/badge/Theme-Tokyo%20Night%20Storm-7aa2f7?style=flat-square)
![chezmoi](https://img.shields.io/badge/Managed%20with-chezmoi-9aa5ce?style=flat-square)

A Wayland desktop with dynamic color schemes, modular Lua and TOML configuration, integrated desktop controls and a reproducible installation workflow powered by [chezmoi](https://www.chezmoi.io/).

The repository manages user configuration and explicitly selected package dependencies, while leaving the kernel, bootloader, graphics drivers and base operating system to openSUSE. System-level changes are documented rather than applied automatically.

## 📸 Gallery

<p align="center">
  <img src="assets/screenshots/desktop.png" width="100%" alt="Desktop overview">
</p>

<p align="center">
  <img src="assets/screenshots/launcher.png" width="49%" alt="Noctalia application launcher">
  <img src="assets/screenshots/control-center.png" width="49%" alt="Noctalia control center">
</p>

<p align="center">
  <img src="assets/screenshots/lockscreen.png" width="49%" alt="Customized Noctalia lock screen">
  <img src="assets/screenshots/power.png" width="49%" alt="Noctalia session menu">
</p>

## 🖥️ Environment

| Component | Software |
| --- | --- |
| Distribution | openSUSE Tumbleweed |
| Compositor | Hyprland (Lua configuration) |
| Desktop shell | Noctalia v5 |
| Status bar / application launcher | Noctalia |
| Notifications / control center | Noctalia |
| Lock screen / idle management | Noctalia |
| Power menu / wallpaper / screenshots | Noctalia |
| Terminal | Kitty |
| Shell / prompt | Fish / Starship |
| Terminal multiplexer | Tmux |
| File manager | Thunar |
| System monitor | Btop |
| Audio | PipeWire / WirePlumber |
| Networking | NetworkManager |
| Desktop portals | XDG Desktop Portal / Hyprland / GTK |
| Secret storage | GNOME Keyring |
| Power management | TLP / tlp-pd |
| Package update indicator | Topgrade Wrapper |
| Default color scheme | Tokyo Night Storm |
| Interface / monospace fonts | Bricolage Grotesque / Dank Mono |
| Icons / cursor | Papirus / Breeze Light |
| Dotfile management | chezmoi / Git |

## ✨ Features

- Modular Hyprland Lua configuration with keyboard-driven navigation, Dwindle and Monocle layouts, workspaces and resize mode.
- Automatic external monitor configuration using the highest available refresh rate at the preferred resolution, with the internal display disabled while an external display is connected.
- Noctalia status bar with integrated launcher, workspaces, connectivity, hardware indicators, update counter, system tray and session menu.
- Native notifications, attached desktop panels, control center and authentication prompt.
- Customized lock screen with monitor-specific layouts, media controls and native animations.
- Dynamic color schemes and wallpaper transitions, with a custom color palette included.
- Automatic theme generation for Hyprland and Kitty through Noctalia's template engine.
- Shared ANSI terminal colors across Fish, Starship and Tmux.
- Full-screen and region screenshots with automatic file saving and clipboard copying.
- Idle locking and display power management, with a caffeine widget in the status bar.
- Topgrade update integration and optional laptop power management through TLP.
- Modular configuration managed with chezmoi and a rerunnable package bootstrap.

## 📂 Repository structure

```text
.
├── .chezmoiignore
├── README.md
├── assets/
│   └── screenshots/              # Desktop screenshots
├── dot_config/                   # User configuration (may be private_dot_config)
│   ├── fish/
│   │   ├── conf.d/
│   │   ├── colors.fish
│   │   └── config.fish
│   ├── hypr/
│   │   ├── config/               # Modular Lua configuration
│   │   ├── hyprland.lua
│   │   └── create_noctalia.lua   # Initial generated theme
│   ├── kitty/
│   │   ├── kitty.conf
│   │   └── themes/
│   │       └── create_noctalia.conf
│   ├── noctalia/
│   │   ├── palettes/
│   │   │   └── clozer.json
│   │   ├── bar.toml
│   │   ├── idle.toml
│   │   ├── lockscreen.toml
│   │   ├── plugins.toml
│   │   ├── shell.toml
│   │   ├── theme.toml
│   │   ├── wallpaper.toml
│   │   └── widgets.toml
│   ├── tmux/
│   ├── starship.toml
│   └── topgrade.toml
├── packages/
│   ├── desktop.txt
│   └── laptop.txt
└── scripts/
    └── bootstrap.sh
```

chezmoi maps source names such as `dot_config`, `private_dot_config`, `create_` and `executable_` to their corresponding paths, permissions and file-management behavior in the home directory.

The `packages/`, `scripts/`, `docs/` and `assets/` directories are excluded from home-directory deployment through `.chezmoiignore`. They are repository resources, not dotfiles to copy into `$HOME`.

## 🚀 Installation

### Requirements

- An existing openSUSE Tumbleweed installation with a regular user account and working `sudo` access.
- Internet access and the standard openSUSE package repositories.
- A working Linux graphics stack, NetworkManager and systemd user session.
- A Hyprland version supporting the Lua configuration API (developed for Hyprland 0.57).
- Noctalia v5 (developed against Noctalia 5.6).

> **Important:** This is a personal workstation configuration, not a general-purpose distribution installer. Review the monitor layout, keyboard settings, font family names, wallpaper paths and existing configuration files before applying it. Back up your home directory and relevant system files first. The bootstrap does not provide transactional rollback.

### 1. Install the initial dependencies

```bash
sudo zypper install git chezmoi
```

### 2. Initialize the dotfiles repository

Replace `YOUR_USERNAME` and `YOUR_REPOSITORY` with the GitHub account and repository name. For a private repository, configure GitHub authentication first and use an appropriate authenticated clone URL.

```bash
chezmoi init https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
cd "$(chezmoi source-path)"
```

Do not use `chezmoi init --apply` for the initial installation. Install the dependencies and review the configuration before deploying it.

### 3. Review the proposed changes

```bash
chezmoi diff
bash -n scripts/bootstrap.sh

# Preview the desktop RPM transaction (Bash)
sudo zypper install --dry-run $(grep -Ev '^[[:space:]]*(#|$)' packages/desktop.txt)
```

The Zypper dry run previews the package transaction without installing packages. Repository metadata may still be refreshed. This is a preview, not a complete test of a fresh installation.

### 4. Run the bootstrap

```bash
./scripts/bootstrap.sh
```

Run the bootstrap as your regular user, **not with `sudo`**. The script requests elevated privileges only for package management.

| Stage | Responsibility |
| --- | --- |
| Environment checks | Verify openSUSE Tumbleweed, Zypper and a non-root user. |
| Repository refresh | Refresh the configured Zypper repositories. |
| Desktop packages | Install the software listed in `packages/desktop.txt`. |
| Laptop packages | Optionally install TLP and tlp-pd from `packages/laptop.txt`. |

The bootstrap does not apply the dotfiles, install fonts, change PAM, alter battery thresholds or enable additional system services automatically.

If a stage returns an error, the script stops. Earlier completed stages are not rolled back; resolve the problem and rerun the installer.

### 5. Install external fonts

The personal fonts are intentionally not included in the repository. Install them manually in `~/.local/share/fonts/`.

| Font family | Used by | Source |
| --- | --- | --- |
| Bricolage Grotesque | Noctalia and interface typography | [Bricolage Grotesque](https://fonts.google.com/specimen/Bricolage+Grotesque) |
| Dank Mono | Kitty and terminal typography | [Dank Mono](https://dank.sh/) (commercial font; install an appropriately licensed and patched copy) |

The exact family names must match those used in the configuration. The terminal setup uses Nerd Font glyphs, so an unpatched version of Dank Mono may not render the icons used by Starship and LSD correctly.

```bash
fc-cache -f
fc-match 'Bricolage Grotesque'
fc-match 'DankMono Nerd Font Mono'
```

Check the family name declared in `~/.config/kitty/kitty.conf` and adjust the second `fc-match` command if your patched font uses a different name. Fontconfig returns a fallback when a requested font is missing, so verify the returned family.

Neovim, Rustup, development tools and personal applications are managed separately from these dotfiles.

### 6. Apply the configuration

```bash
chezmoi diff
chezmoi apply
noctalia config validate ~/.config/noctalia
```

For an existing Noctalia installation, review the GUI overrides in `~/.local/state/noctalia/settings.toml`. These can take precedence over the managed TOML files. Back them up before making any changes; do not remove the entire state directory.

Review and configure the optional system integrations described below before relying on them.

### 7. Start the desktop

Log out of the existing graphical session if necessary. From a TTY, start Hyprland:

```bash
exec start-hyprland
```

Noctalia starts automatically through Hyprland's startup event. This setup starts Hyprland directly; it does not require UWSM or a display manager.

## 📦 Package management

The package lists contain explicitly selected software rather than a complete list of RPM dependencies. Zypper resolves the dependency graph using the configured repositories.

| File | Purpose |
| --- | --- |
| `packages/desktop.txt` | Compositor, shell, portals, multimedia, terminal, file manager, appearance and utilities. |
| `packages/laptop.txt` | Optional laptop power management packages. |

Add new software to the relevant package list. The installer accepts one package name per line, blank lines and `#` comments. Existing installations are handled by Zypper.

Hyprland, Noctalia, Chezmoi and Topgrade were installed from the standard openSUSE Tumbleweed OSS repository. No third-party RPM repositories are required by the bootstrap.

Package versions are not pinned: this repository reproduces the intended configuration, not an identical historical Tumbleweed snapshot. Review Zypper's proposed transaction, particularly if package names or repository availability have changed.

## 🎨 Theming

Noctalia is the central source of colors for the desktop. The default color scheme is **Tokyo Night Storm**, selected from the community palettes. A custom Clozer palette is also included in `~/.config/noctalia/palettes/clozer.json`.

The built-in template engine generates the corresponding configuration for Hyprland and Kitty. Fish, Starship and Tmux use the terminal's ANSI colors instead of defining an independent fixed palette.

```text
Noctalia
├── Hyprland
│   └── Window borders
└── Kitty
    └── ANSI color palette
        ├── Fish
        ├── Starship
        └── Tmux
```

The generated files are managed using chezmoi's `create_` attribute:

| File | Purpose |
| --- | --- |
| `~/.config/hypr/noctalia.lua` | Generated Hyprland theme. |
| `~/.config/kitty/themes/noctalia.conf` | Generated Kitty color scheme. |

chezmoi creates these files if they are missing but preserves subsequent changes made by Noctalia. This makes the initial theme available on a fresh installation without forcing the same colors on every `chezmoi apply`.

Wallpaper transitions, color schemes and theme generation are configured in `~/.config/noctalia/theme.toml` and `~/.config/noctalia/wallpaper.toml`.

GTK and Qt theme synchronization is not part of the dynamic template setup; those applications retain their independently configured appearance.

## ⚙️ System integration

### Desktop services

Noctalia is started by Hyprland rather than by a custom systemd user service. It provides the status bar, launcher, notifications, lock screen, idle management, session menu and authentication interface.

The audio and desktop portal services use the distribution's existing systemd and D-Bus activation mechanisms.

```bash
systemctl --user status pipewire.service wireplumber.service
systemctl --user status pipewire-pulse.socket
systemctl --user status xdg-desktop-portal.service
systemctl --user status xdg-desktop-portal-hyprland.service
systemctl --user status xdg-desktop-portal-gtk.service
```

NetworkManager is expected to be configured and running on the host. The bootstrap leaves existing network configuration untouched.

### Secret storage

GNOME Keyring provides the Secret Service API for applications that need to store credentials securely.

This setup starts from a TTY, so automatic unlocking of the login keyring depends on PAM configuration for the `login` service. Existing display-manager-based PAM integration may not cover TTY logins.

Inspect the current PAM configuration and back it up before making changes. Use openSUSE's `pam-config` tooling to configure GNOME Keyring for TTY authentication if necessary. Do not copy PAM configuration from another machine blindly.

```bash
busctl --user list | grep org.freedesktop.secrets
ls ~/.local/share/keyrings/
```

The login keyring should use the account's login password for automatic unlocking. Existing collections and their stored secrets are not migrated or deleted by the bootstrap. Keyring files must never be committed to the dotfiles repository.

### Package update indicator

The status bar uses the community Topgrade Wrapper plugin (`nightwatch75/topgrade-wrapper`) to check for available updates and launch Topgrade in Kitty.

Plugin configuration lives in `~/.config/noctalia/plugins.toml`, while widget appearance and placement are configured in `widgets.toml` and `bar.toml`.

Topgrade's own configuration is stored in `~/.config/topgrade.toml`. On Tumbleweed, distribution upgrades should use `zypper dup` rather than a regular package update workflow.

```bash
topgrade --dry-run
```

The plugin is configured to check for updates periodically, with notifications enabled and automatic confirmation disabled. The update indicator is not an unattended distribution upgrade service. Review the transaction before confirming an upgrade.

Community plugins and palettes are obtained separately by Noctalia; their downloaded state and caches are not tracked in Git. Internet access may be required during initial setup.

### Battery and idle management

TLP is optional and is installed through the laptop package list. The ThinkPad-specific battery thresholds are not deployed by chezmoi.

| Setting | Value |
| --- | --- |
| Start charging threshold | 50% |
| Stop charging threshold | 60% |
| Battery warning | 25% |
| Idle lock | 5 minutes |
| Display power off | 10 minutes |
| Display power off while locked | 1 minute |
| Automatic suspend | Disabled (30-minute timeout configured) |
| Lock before suspend | Enabled |

On supported hardware, TLP and tlp-pd can be enabled manually after checking that no competing power-profile daemon is active:

```bash
sudo systemctl enable --now tlp.service
sudo systemctl enable --now tlp-pd.service
sudo tlp-stat -s
sudo tlp-stat -b
```

For a compatible ThinkPad battery, an optional override in `/etc/tlp.d/01-battery.conf` is:

```ini
START_CHARGE_THRESH_BAT0=50
STOP_CHARGE_THRESH_BAT0=60
```

Check the battery identifier, supported thresholds and existing TLP configuration before using these values. They are personal hardware settings, not requirements of the desktop.

Noctalia manages idle actions through `~/.config/noctalia/idle.toml`. The caffeine widget temporarily inhibits configured idle behavior.

### Hardware-specific configuration

`~/.config/hypr/config/monitors.lua` was designed for a Lenovo ThinkPad P14s Gen 6 AMD with up to two external displays.

| Display configuration | Workspace assignment |
| --- | --- |
| Internal display only (`eDP-1`) | Workspaces 1–10 |
| Single external display | Workspaces 1–10 on the external display |
| Dual external displays (`DP-1` + `HDMI-A-1`) | Workspaces 5–10 on DisplayPort; 1–4 on HDMI |

With the expected pair of external displays connected, DisplayPort is positioned on the left and HDMI on the right. The internal display is disabled when an external display is active, and existing workspaces are relocated as the monitor layout changes.

The configuration recognizes HDMI, DisplayPort, DVI and VGA connector names and uses scale 1. Adjust connector names, scaling and workspace assignments for different hardware or HiDPI displays. The monitor-specific Noctalia lock-screen widgets may also need to be rearranged.

## ⌨️ Keybindings

`Super` refers to the Windows key. The authoritative bindings are in `~/.config/hypr/config/keybinds.lua`.

| Shortcut | Action |
| --- | --- |
| `Super + Return` | Open Kitty |
| `Super + D` | Open application launcher |
| `Super + S` | Open control center |
| `Super + ,` | Open Noctalia settings |
| `Super + Q` | Close active window |
| `Super + F` | Toggle fullscreen |
| `Super + Shift + F` | Toggle maximized mode |
| `Super + Shift + Space` | Toggle floating |
| `Super + V` | Toggle split |
| `Super + H/J/K/L` | Focus window in direction / cycle windows in Monocle |
| `Super + Shift + H/J/K/L` | Move window in direction |
| `Super + W` | Toggle Dwindle / Monocle |
| `Super + 1–9/0` | Switch workspace (0 selects workspace 10) |
| `Super + Shift + 1–9/0` | Move window to workspace without following it |
| `Super + R` | Enter resize mode; use H/J/K/L to resize |
| `Escape` / `Return` | Exit resize mode |
| `Super + Left mouse button` | Move window |
| `Super + Right mouse button` | Resize window |
| `Super + Shift + S` | Capture selected region |
| `Super + Shift + P` | Capture full screen |
| `Super + T` | Open wallpaper selector |
| `Super + Shift + E` | Exit Hyprland |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | Adjust volume |
| `XF86AudioMute` | Toggle audio mute |

The Noctalia session menu provides lock, log out, reboot and shutdown actions. The configured suspend action is hidden and the enabled actions have no countdown. Save your work before leaving the session or shutting down the computer.

Screenshots are saved in `~/Pictures/Screenshots/` and copied to the clipboard.

## 🔧 Maintaining the dotfiles

### Edit the live configuration

```bash
$EDITOR ~/.config/noctalia/bar.toml
noctalia config validate ~/.config/noctalia
chezmoi add ~/.config/noctalia/bar.toml
```

This workflow allows you to test changes locally before recording them in the source repository. Use your preferred editor or replace `$EDITOR` with the editor command.

### Edit the managed source directly

```bash
chezmoi edit ~/.config/noctalia/bar.toml
chezmoi diff
chezmoi apply ~/.config/noctalia/bar.toml
```

### Noctalia settings and generated files

Noctalia's graphical settings can write overrides to `~/.local/state/noctalia/settings.toml`. They are not automatically captured by chezmoi when adding `~/.config/noctalia/`.

Export the effective configuration for review:

```bash
noctalia config export --credentials omit > ~/noctalia-export.toml
```

Move intentional changes into the appropriate modular TOML files and validate them. Review absolute paths and personal data before committing. Keep runtime state, clipboard history, notification history, downloaded plugins and credentials out of Git.

If removing superseded GUI overrides, back up `settings.toml` and stop Noctalia or exit the graphical session first to avoid concurrent writes. Verify the resulting configuration before committing it.

Do not re-add generated theme files as ordinary managed files: their `create_` attribute is intentional.

### Commit and synchronize changes

```bash
cd "$(chezmoi source-path)"
git status
git diff
git add -A
git diff --cached
git commit -m "Update desktop configuration"
git push
```

Use `chezmoi re-add` to capture changes to already managed files, after reviewing them. Use `chezmoi forget` to stop managing a file without deleting the local copy. To update an existing checkout, fetch changes and review them before applying them:

```bash
cd "$(chezmoi source-path)"
git pull --ff-only
chezmoi diff
chezmoi apply
```

After changing package lists, rerun the bootstrap separately. `chezmoi apply` alone does not install RPM packages, configure PAM, copy files into `/etc` or enable system services.

## 🔍 Verification and troubleshooting

```bash
chezmoi status
chezmoi diff

# Check bootstrap syntax
bash -n scripts/bootstrap.sh

# Validate Noctalia configuration
noctalia config validate ~/.config/noctalia

# Inspect the compositor and monitor layout
hyprctl monitors all
hyprctl workspaces
hyprctl workspacerules
hyprctl configerrors

# Check audio and desktop portals
pactl info
systemctl --user status wireplumber.service xdg-desktop-portal.service
```

If Noctalia displays unexpected settings, inspect its local GUI overrides. If icons are missing, check the exact font family names and rebuild the font cache. If theme synchronization fails, verify that the Hyprland and Kitty templates are enabled in `theme.toml`.

For package update issues, run `topgrade --dry-run` and inspect the plugin configuration. For battery management issues, check `sudo tlp-stat -s` and `sudo tlp-stat -b`. For monitor layout issues, review `monitors.lua` and use `hyprctl rollinglog -f` to inspect compositor events.

The configuration was developed on a working Tumbleweed installation. A complete deployment on a clean Tumbleweed installation remains to be validated. Review the package lists, hardware assumptions and service availability before relying on it for disaster recovery.

## 📜 Credits and licensing

The desktop configuration is inspired by the following projects:

- [Hyprland](https://hypr.land/) — Wayland compositor.
- [Noctalia](https://noctalia.dev/) — desktop shell and dynamic theming.
- [Tokyo Night](https://github.com/folke/tokyonight.nvim) — color palette inspiration.
- [Papirus Icon Theme](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) — icon theme, installed through Zypper.
- [chezmoi](https://www.chezmoi.io/) — dotfile management.

Third-party assets retain their respective licenses. Preserve upstream copyright notices and license texts, and satisfy their redistribution requirements before sharing this repository. Verify the origin and redistribution rights of wallpapers and generated theme resources before publishing them.

Personal fonts are not distributed with this repository. Bricolage Grotesque and Dank Mono must be obtained and installed separately; Dank Mono is a commercial font.
