{ ... }: {
  imports = [
    ./modules/hyprland
    ./modules/alacritty.nix
    ./modules/desktop.nix
    ./modules/packages.nix
  ];

  home.username = "nurmalm";
  home.homeDirectory = "/home/nurmalm";
  home.stateVersion = "26.05";

  xdg.enable = true;

  programs.home-manager.enable = true;
}
