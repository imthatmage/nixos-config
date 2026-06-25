{ ... }: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/display.nix
    ../../modules/nixos/packages.nix
    ../../modules/nixos/system.nix
  ];

  system.stateVersion = "26.05";
}
