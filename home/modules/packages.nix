{ pkgs, ... }: {
  home.packages = with pkgs; [
    ungoogled-chromium
    claude-code
    telegram-desktop
    kitty
    wofi
    anyrun
    amnezia-vpn
    tree
  ];
}
