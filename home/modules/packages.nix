{ pkgs, ... }:
let
  # Use XWayland for Telegram's context menus and render at 120% (96 × 1.2 DPI).
  telegram = pkgs.telegram-desktop.overrideAttrs (old: {
    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.makeWrapper ];
    postFixup = (old.postFixup or "") + ''
      wrapProgramShell "$out/bin/Telegram" --run '
        case ":$XDG_CURRENT_DESKTOP:" in
          *:Hyprland:*|*:hyprland:*)
            if [ -n "$DISPLAY" ] && [ -z "$QT_QPA_PLATFORM" ]; then
              export QT_QPA_PLATFORM=xcb
              export QT_FONT_DPI="''${QT_FONT_DPI:-115}"
            fi
            ;;
        esac
      '
    '';
  });
in
{
  home.packages = with pkgs; [
    firefox
    ungoogled-chromium
    claude-code
    opencode
    herdr
    telegram
    wofi
    anyrun
    amnezia-vpn
    tree
    bitwig-studio
  ];
}
