{ pkgs, ... }: {
  home.packages = with pkgs; [
    firefox
    ungoogled-chromium
    claude-code
    telegram-desktop
    wofi
    anyrun
    amnezia-vpn
    tree
  ];
}
