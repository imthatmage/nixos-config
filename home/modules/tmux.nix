{ pkgs, ... }: {
  programs.tmux = {
    enable = true;
    terminal = "screen-256color";
    prefix = "C-Space";
    escapeTime = 0;
    baseIndex = 1;
    mouse = true;
    focusEvents = true;
    historyLimit = 5000;

    # tmux-sensible как базовые дефолты в начале конфига
    # (все опции ниже их переопределяют)
    sensibleOnTop = true;

    extraConfig = ''
      # set-option -sa terminal-overrides ",xterm*:Tc"
      set -g terminal-overrides ",alacritty:Tc"

      bind-key ` last-window

      set-option -g renumber-windows on

      set -g status-position bottom
      set -g status-bg colour234
      set -g status-fg colour137
      set -g status-left '''
      set -g status-right '#[fg=colour233,bg=colour241,bold] %d/%m #[fg=colour233,bg=colour245,bold] %H:%M:%S '
      set -g status-right-length 50
      set -g status-left-length 20

      setw -g window-status-current-format ' #I#[fg=colour250]:#[fg=colour255]#W#[fg=colour50]#F '
      setw -g window-status-format ' #I#[fg=colour237]:#[fg=colour250]#W#[fg=colour244]#F '

      bind '"' split-window -v -c "#{pane_current_path}"
      bind % split-window -h -c "#{pane_current_path}"

      bind -n C-S-Left { swap-window -t -1; previous-window }
      bind -n C-S-Right { swap-window -t +1; next-window }
    '';
  };
}
