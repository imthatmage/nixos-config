{ pkgs, ... }: {
  wayland.windowManager.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    # Integrate with systemd session so other user services start after Hyprland
    systemd.enable = true;
  };

  # Hyprland prefers hyprland.lua over hyprland.conf when both are present.
  # Nix '' strings pass backslashes through literally, so TOML/Lua escape
  # sequences inside sourced files remain valid.
  xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;
}
