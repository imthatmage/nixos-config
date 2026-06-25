{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    git
    wget
    neovim
    fastfetch
    amneziawg-tools
    libnotify
  ];

  programs.amnezia-vpn.enable = true;
}
