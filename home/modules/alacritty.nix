{ ... }: {
  xdg.configFile."alacritty/alacritty.toml".text = ''
    [[keyboard.bindings]]
    key = "Return"
    mods = "Shift"
    chars = "\u001B\r"
  '';
}
