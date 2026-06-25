{ ... }: {
  services.xserver.enable = true;

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  services.displayManager.ly.enable = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
