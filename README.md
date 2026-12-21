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
│   ├── fonts.nix                # JetBrainsMono Nerd Font
│   ├── syncthing.nix            # file sync daemon, web UI on 127.0.0.1:8384
│   └── system.nix               # timezone, users, nix settings, auto-GC
└── home/                        # home-manager for user nurmalm
    ├── default.nix              # imports modules, sets stateVersion
    └── modules/
        ├── hyprland/
        │   ├── default.nix      # enables Hyprland + systemd session integration
        │   └── hyprland.lua     # Hyprland config (Lua API)
        ├── alacritty.nix        # alacritty keybindings via xdg.configFile
        ├── desktop.nix          # dunst notification daemon, waybar, hyprpaper
        └── packages.nix         # user packages (browser, apps, tools)
```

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

Home-manager refuses to overwrite files it doesn't own. Before the first successful rebuild, remove any pre-existing config files that this repo manages:

```bash
rm ~/.config/hypr/hyprland.lua
rm ~/.config/alacritty/alacritty.toml
sudo nixos-rebuild switch --flake ~/nixos-config#frame
```

After that, those files become symlinks into the Nix store and are fully managed.

## Adding packages

| Where | File | Use for |
|-------|------|---------|
| System | `modules/nixos/packages.nix` | Tools needed by all users or before login (terminals, CLI tools) |
| User | `home/modules/packages.nix` | GUI apps, user-specific tools |

Search available packages at <https://search.nixos.org/packages>.

## Key design decisions

- **home-manager is embedded** — `nixos-rebuild switch` applies both system and user config; there is no separate `home-manager switch` command.
- **`useGlobalPkgs = true`** — home-manager shares the system nixpkgs, so there is no version skew between system and user packages.
- **Hyprland uses Lua config** — `hyprland.lua` is placed via `xdg.configFile`. Hyprland prefers `.lua` over `.conf` when both exist. The home-manager `wayland.windowManager.hyprland` module is still enabled for its systemd session target.
- **Terminals stay in system packages** — alacritty and kitty are in `modules/nixos/packages.nix` so they are always available, even if home-manager fails to activate.
- **Auto-GC** — Nix store is garbage-collected weekly, removing store paths older than 14 days (`modules/nixos/system.nix`).
- **Syncthing is a system service** — it's a background daemon like PipeWire, not tied to the graphical session, so it starts at boot. Devices and folders are paired imperatively via the web UI at `127.0.0.1:8384`; Nix only manages the service itself.
