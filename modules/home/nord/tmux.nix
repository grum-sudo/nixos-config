{ config, pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    shell = "${pkgs.bash}/bin/bash"; 
    terminal = "tmux-256color";
    mouse = true;
    baseIndex = 1;
    keyMode = "vi";
    newSession = true;
    
    extraConfig = ''
      set -ga terminal-overrides ",*:RGB"
      set -g set-clipboard on
      set -g renumber-windows on
      set -g pane-base-index 1
      set-window-option -g pane-base-index 1

      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R

      unbind %
      bind v split-window -h -c "#{pane_current_path}"
      unbind '"'
      bind s split-window -v -c "#{pane_current_path}"

      unbind r
      bind r source-file ~/.config/tmux/tmux.conf

      bind-key -T copy-mode-vi v send-keys -X begin-selection
      bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
      bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
      unbind -T copy-mode-vi MouseDragEnd1Pane

      bind -n M-h select-pane -L
      bind -n M-j select-pane -D
      bind -n M-k select-pane -U
      bind -n M-l select-pane -R
      bind -n M-1 select-window -t 1
      bind -n M-2 select-window -t 2
      bind -n M-3 select-window -t 3
      bind -n M-4 select-window -t 4
      bind -n M-5 select-window -t 5
      bind -n M-6 select-window -t 6
      bind -n M-7 select-window -t 7
      bind -n M-8 select-window -t 8
      bind -n M-9 select-window -t 9
      bind -n S-Left previous-window
      bind -n S-Right next-window

      nord_bg="#2E3440"
      nord_fg="#D8DEE9"
      nord_cyan="#88C0D0"
      nord_gray="#434C5E"
      nord_magenta="#B48EAD"
      nord_red="#BF616A"
      nord_green="#A3BE8C"
      nord_yellow="#EBCB8B"
      nord_blue="#81A1C1"
      nord_black4="#4C566A"

      set -g status "on"
      set -g status-bg "''${nord_bg}"
      set -g status-justify "left"
      set -g status-left-length "100"
      set -g status-right-length "100"

      set -g message-style "fg=''${nord_cyan},bg=''${nord_gray},align=centre"
      set -g message-command-style "fg=''${nord_cyan},bg=''${nord_gray},align=centre"
      set -g pane-border-style "fg=''${nord_gray}"
      set -g pane-active-border-style "fg=''${nord_blue}"
      set -g window-status-activity-style "fg=''${nord_fg},bg=''${nord_bg},none"
      set -g window-status-separator ""
      set -g window-status-style "fg=''${nord_fg},bg=''${nord_bg},none"

      set -g window-status-current-format "#[fg=''${nord_blue},bg=''${nord_bg}] #I: #[fg=''${nord_magenta},bg=''${nord_bg}](✓) #[fg=''${nord_cyan},bg=''${nord_bg}]#(echo '#{pane_current_path}' | rev | cut -d'/' -f-2 | rev) #[fg=''${nord_magenta},bg=''${nord_bg}]"
      set -g window-status-format "#[fg=''${nord_blue},bg=''${nord_bg}] #I: #[fg=''${nord_fg},bg=''${nord_bg}]#W"
      set -g status-right "#[fg=''${nord_blue},bg=''${nord_bg},nobold,nounderscore,noitalics]#[fg=''${nord_bg},bg=''${nord_blue},nobold,nounderscore,noitalics] #[fg=''${nord_fg},bg=''${nord_gray}] #W #{?client_prefix,#[fg=''${nord_magenta}],#[fg=''${nord_cyan}]}#[bg=''${nord_gray}]#{?client_prefix,#[bg=''${nord_magenta}],#[bg=''${nord_cyan}]}#[fg=''${nord_bg}] #[fg=''${nord_fg},bg=''${nord_gray}] #S "
      set -g status-left ""
      set -g clock-mode-colour "''${nord_blue}"
      set -g mode-style "fg=''${nord_blue} bg=''${nord_black4} bold"
    '';
  };
}
