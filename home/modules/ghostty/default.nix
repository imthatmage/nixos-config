{ lib, pkgs, ... }:
let
  # 1.3 supports a byte limit only. 1.4 also renamed the dual clipboard mode.
  history = if lib.versionAtLeast pkgs.ghostty.version "1.4" then ''
    copy-on-select = both
    scrollback-limit-lines = 10000
  '' else ''
    copy-on-select = clipboard
    scrollback-limit = 10000000
  '';
in
{
  xdg.configFile."ghostty/config.ghostty".text = ''
    command = ${pkgs.bashInteractive}/bin/bash
    ${history}
  '' + builtins.readFile ./config.ghostty;
}
