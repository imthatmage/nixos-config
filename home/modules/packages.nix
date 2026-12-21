{ pkgs, ... }: {
  home.packages = with pkgs; [
    firefox
    ungoogled-chromium
    claude-code
    opencode
    herdr
    telegram-desktop
    wofi
    anyrun
    amnezia-vpn
    tree
    bitwig-studio
  ];
}
