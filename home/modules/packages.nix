{ pkgs, ... }: {
  home.packages = with pkgs; [
    ungoogled-chromium
    claude-code
    telegram-desktop
    wofi
    anyrun
    amnezia-vpn
    tree
  ];
}
