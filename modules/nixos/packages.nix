{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    git
    gh
    wget
    neovim
    fastfetch
    amneziawg-tools
    libnotify
    alacritty
    ghostty
    kitty
  ];

  programs.amnezia-vpn.enable = true;
}
