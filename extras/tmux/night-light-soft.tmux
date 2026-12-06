# Night Light Soft for tmux
# https://github.com/arvindchoudhary33/night-light.nvim

set -g status-style "bg=#1e1c1a,fg=#dcd5c6"
set -g status-left "#[fg=#161513,bold,bg=#{?client_prefix,#e5c07b,#8199f0}] #S #[default] "
set -g status-right "#[fg=#9e988c]%H:%M "
set -g window-status-separator ""
set -g window-status-format "#[fg=#9e988c] #I:#W "
set -g window-status-current-format "#[fg=#dcd5c6,bold] #I:#W "

set -g pane-border-style "fg=#57534d"
set -g pane-active-border-style "fg=#8199f0"
set -g message-style "bg=#1f1d1b,fg=#dcd5c6"
set -g message-command-style "bg=#1f1d1b,fg=#dcd5c6"
set -g mode-style "bg=#2e3244,fg=#dcd5c6"
set -g clock-mode-colour "#8199f0"
set -g display-panes-colour "#57534d"
set -g display-panes-active-colour "#8199f0"

# Newer tmux only; -q skips them quietly on older versions.
set -gq copy-mode-match-style "bg=#e5c07b,fg=#161513"
set -gq copy-mode-current-match-style "bg=#8199f0,fg=#161513,bold"
set -gq menu-style "bg=#1f1d1b,fg=#dcd5c6"
set -gq menu-selected-style "bg=#8199f0,fg=#161513"
set -gq menu-border-style "fg=#57534d"
set -gq popup-style "bg=#1f1d1b,fg=#dcd5c6"
set -gq popup-border-style "fg=#57534d"
