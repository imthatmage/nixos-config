{ ... }: {
  # fzf integration lives on the shell, so let home-manager manage bash.
  programs.bash.enable = true;

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;

    # Ctrl-T: paste selected file paths into the command line.
    fileWidgetCommand = "find . -type f -not -path '*/.git/*'";

    # Alt-C: cd into the selected directory.
    changeDirWidgetCommand = "find . -type d -not -path '*/.git/*'";

    defaultOptions = [
      "--height 40%"
      "--layout=reverse"
      "--border"
      "--info=inline"
    ];
  };
}
