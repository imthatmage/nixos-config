{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    git
    wget
    neovim
    fastfetch
    amneziawg-tools
    libnotify
    alacritty
    kitty
  ];

  programs.amnezia-vpn.enable = true;
}
