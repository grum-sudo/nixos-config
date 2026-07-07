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

      gb_bg="#282828"
      gb_fg="#ebdbb2"
      gb_cyan="#8ec07c"
      gb_gray="#504945"
      gb_magenta="#d3869b"
      gb_red="#cc241d"
      gb_green="#98971a"
      gb_yellow="#fabd2f"
      gb_blue="#458588"
      gb_orange="#fe8019"

      set -g status "on"
      set -g status-bg "''${gb_bg}"
      set -g status-justify "left"
      set -g status-left-length "100"
      set -g status-right-length "100"

      set -g message-style "fg=''${gb_cyan},bg=''${gb_gray},align=centre"
      set -g message-command-style "fg=''${gb_cyan},bg=''${gb_gray},align=centre"
      set -g pane-border-style "fg=''${gb_gray}"
      set -g pane-active-border-style "fg=''${gb_blue}"
      set -g window-status-activity-style "fg=''${gb_fg},bg=''${gb_bg},none"
      set -g window-status-separator ""
      set -g window-status-style "fg=''${gb_fg},bg=''${gb_bg},none"

      set -g window-status-current-format "#[fg=''${gb_blue},bg=''${gb_bg}] #I: #[fg=''${gb_magenta},bg=''${gb_bg}](✓) #[fg=''${gb_cyan},bg=''${gb_bg}]#(echo '#{pane_current_path}' | rev | cut -d'/' -f-2 | rev) #[fg=''${gb_magenta},bg=''${gb_bg}]"
      set -g window-status-format "#[fg=''${gb_blue},bg=''${gb_bg}] #I: #[fg=''${gb_fg},bg=''${gb_bg}]#W"
      
      set -g status-right "#[fg=''${gb_blue},bg=''${gb_bg},nobold,nounderscore,noitalics]#[fg=''${gb_bg},bg=''${gb_blue},nobold,nounderscore,noitalics] #[fg=''${gb_fg},bg=''${gb_gray}] #W #{?client_prefix,#[fg=''${gb_magenta}],#[fg=''${gb_cyan}]}#[bg=''${gb_gray}]#{?client_prefix,#[bg=''${gb_magenta}],#[bg=''${gb_cyan}]}#[fg=''${gb_bg}] #[fg=''${gb_fg},bg=''${gb_gray}] #S "
      set -g status-left ""
      
      set -g clock-mode-colour "''${gb_blue}"
      set -g mode-style "fg=''${gb_blue} bg=''${gb_gray} bold"
    '';
  };
}
