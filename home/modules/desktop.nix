{
  pkgs,
  config,
  lib,
  ...
}:
{
  services.dunst.enable = true;

  home.packages = with pkgs; [
    awww # wallpaper daemon with runtime switching + transitions (swww fork)
    waypaper # GUI wallpaper picker (folder browser), uses awww backend
    networkmanagerapplet
    pavucontrol
  ];

  # Ensure the wallpaper folder exists and seed a waypaper config pointing at it
  # (waypaper needs to own/write this file, so we only create it if missing).
  home.activation.wallpaperSetup = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        run mkdir -p "${config.home.homeDirectory}/Wallpapers"
        cfg="${config.xdg.configHome}/waypaper/config.ini"
        if [ ! -e "$cfg" ]; then
          run mkdir -p "$(dirname "$cfg")"
          run cat > "$cfg" <<EOF
    [Settings]
    backend = awww
    folder = ${config.home.homeDirectory}/Wallpapers
    monitors = All
    fill = fill
    sort = name
    EOF
        fi
  '';
}
