{ pkgs, ... }:
let
  lock = "${pkgs.procps}/bin/pgrep -u $(id -u) -x swaylock >/dev/null || ${pkgs.swaylock}/bin/swaylock -f";
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    configType = "lua";
    systemd.enable = true;
    extraConfig = builtins.readFile ./hyprland.lua;
  };

  home.packages = with pkgs; [
    brightnessctl
    hyprlauncher
    playerctl
    xrandr
  ];

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Amber";
    size = 32;
    gtk.enable = true;
  };

  programs.swaylock = {
    enable = true;
    settings = {
      color = "1d2021";
      show-keyboard-layout = true;
    };
  };

  services.hypridle = {
    enable = true;
    systemdTarget = "hyprland-session.target";
    settings = {
      general = {
        lock_cmd = lock;
        before_sleep_cmd = lock;
        inhibit_sleep = 3;
      };
      listener = [
        {
          timeout = 600;
          on-timeout = lock;
        }
      ];
    };
  };
}
