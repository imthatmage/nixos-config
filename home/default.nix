{ ... }: {
  imports = [
    ./modules/hyprland
    ./modules/alacritty.nix
    ./modules/ghostty
    ./modules/desktop.nix
    ./modules/fzf.nix
    ./modules/tmux.nix
    ./modules/yazi.nix
    ./modules/packages.nix
    ./modules/waybar
  ];

  home.username = "nurmalm";
  home.homeDirectory = "/home/nurmalm";
  home.stateVersion = "26.05";

  xdg.enable = true;

  programs.home-manager.enable = true;
}
