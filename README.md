# NixOS Configuration — frame

Flake-based NixOS config with embedded home-manager for the `frame` host.

## Structure

```
nixos-config/
├── flake.nix                    # inputs: nixpkgs (unstable) + home-manager
├── hosts/frame/
│   ├── default.nix              # host entry point, imports all modules
│   └── hardware-configuration.nix
├── modules/nixos/               # system-level configuration
│   ├── boot.nix                 # systemd-boot, EFI
│   ├── networking.nix           # hostname (frame), NetworkManager
│   ├── display.nix              # Hyprland + ly login manager + OZONE_WL
│   ├── packages.nix             # system-wide packages + amnezia-vpn
│   ├── audio.nix                # PipeWire for studio: rtkit, JACK, low latency
│   ├── fonts.nix                # JetBrainsMono and Hack Nerd Fonts
│   ├── syncthing.nix            # file sync daemon, web UI on 127.0.0.1:8384
│   └── system.nix               # timezone, users, nix settings, auto-GC
└── home/                        # home-manager for user nurmalm
    ├── default.nix              # imports modules, sets stateVersion
    └── modules/
        ├── hyprland/
        │   ├── default.nix      # enables Hyprland + systemd session integration
        │   └── hyprland.lua     # Hyprland config (Lua API)
        ├── alacritty.nix        # alacritty keybindings via xdg.configFile
        ├── ghostty/             # terminal colors, keybindings and scrollback
        ├── waybar/              # per-monitor workspace labels and panel style
        ├── desktop.nix          # desktop services and wallpaper tools
        └── packages.nix         # user packages (browser, apps, tools)
```

## Hyprland

The external monitor gets focus when connected. The laptop display (`eDP-1`) sits to the right of `DP-5`. Both use scale 1.2. Adjust the output names in `home/modules/hyprland/hyprland.lua` if `hyprctl monitors` reports different connectors.

Hyprland renders all XWayland windows at native resolution (`force_zero_scaling`). Telegram uses XWayland under Hyprland to keep context menus clickable. Its Qt wrapper in `home/modules/packages.nix` defaults to 115 DPI for 120% scaling. If you change the monitor scale, adjust this value to 96 times the new scale, rounded to the nearest integer.

Each screen has nine workspaces. Hyprland uses global IDs (1–9, 11–19, …) and Waybar shows 1–9 on each screen. When you unplug the external monitor, windows from both screens share the corresponding numbered workspace on the laptop.

| Shortcut | Action |
|---|---|
| Super + 1–9 or mouse wheel | Switch workspace on the focused monitor |
| Super + Shift + 1–9 | Move the window to a local workspace and follow it |
| Super + Ctrl + ←/→ or Super + comma/period | Focus the previous or next monitor |
| Super + Shift + ←/→ or Super + Shift + comma/period | Move the window to the adjacent monitor and follow it |
| Super + left drag | Drag a window across monitors |
| Super + Enter | Open Ghostty |
| Super + E | Open Yazi in Ghostty |
| Super + Space or Alt + Shift | Synchronize the keyboard layout across devices |
| Super + L | Lock the session |

Hypridle also locks the session before sleep and after ten minutes of inactivity. Ghostty keeps 10,000 lines of scrollback on version 1.4 and later. The pinned 1.3 release uses a 10 MB limit.

## Commands

### Apply changes

```bash
sudo nixos-rebuild switch --flake ~/nixos-config#frame
```

Rebuilds the system **and** applies home-manager in one step. Always run this after editing any file in this repo.

### Preview changes without applying

```bash
sudo nixos-rebuild dry-activate --flake ~/nixos-config#frame
```

### Update inputs to latest nixpkgs / home-manager

```bash
nix flake update ~/nixos-config
```

Then rebuild to apply the updated versions.

### Format Nix files

```bash
nix fmt ~/nixos-config
```

## First-time activation (home-manager file conflicts)

If Home Manager reports a conflict, move the listed unmanaged files to a backup directory before retrying the rebuild. Check existing Hyprland, Waybar, Ghostty and Alacritty files for local changes you want to keep. Home Manager links the managed files into the Nix store.

## Adding packages

| Where | File | Use for |
|-------|------|---------|
| System | `modules/nixos/packages.nix` | Tools needed by all users or before login (terminals, CLI tools) |
| User | `home/modules/packages.nix` | GUI apps, user-specific tools |

Search available packages at <https://search.nixos.org/packages>.

## Key design decisions

- **home-manager is embedded** — `nixos-rebuild switch` applies both system and user config; there is no separate `home-manager switch` command.
- **`useGlobalPkgs = true`** — home-manager shares the system nixpkgs, so there is no version skew between system and user packages.
- **Hyprland uses Lua** — Home Manager combines `home/modules/hyprland/hyprland.lua` with its systemd startup and shutdown hooks using `extraConfig`.
- **Terminals stay in system packages** — Ghostty, Alacritty and Kitty are in `modules/nixos/packages.nix` so they are available even if Home Manager fails to activate.
- **Auto-GC** — Nix store is garbage-collected weekly, removing store paths older than 14 days (`modules/nixos/system.nix`).
- **Syncthing is a system service** — it's a background daemon like PipeWire, not tied to the graphical session, so it starts at boot. Devices and folders are paired imperatively via the web UI at `127.0.0.1:8384`; Nix only manages the service itself.
