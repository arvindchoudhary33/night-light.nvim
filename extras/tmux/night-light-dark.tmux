# Night Light Dark for tmux
# https://github.com/arvindchoudhary33/night-light.nvim

set -g status-style "bg=#1c1d1f,fg=#d0d0d0"
set -g status-left "#[fg=#111213,bold,bg=#{?client_prefix,#e5c07b,#7a96ff}] #S #[default] "
set -g status-right "#[fg=#9a9ca1]%H:%M "
set -g window-status-separator ""
set -g window-status-format "#[fg=#9a9ca1] #I:#W "
set -g window-status-current-format "#[fg=#d0d0d0,bold] #I:#W "

set -g pane-border-style "fg=#55575c"
set -g pane-active-border-style "fg=#7a96ff"
set -g message-style "bg=#1c1d1f,fg=#d0d0d0"
set -g message-command-style "bg=#1c1d1f,fg=#d0d0d0"
set -g mode-style "bg=#283252,fg=#d0d0d0"
set -g clock-mode-colour "#7a96ff"
set -g display-panes-colour "#55575c"
set -g display-panes-active-colour "#7a96ff"

# Newer tmux only; -q skips them quietly on older versions.
set -gq copy-mode-match-style "bg=#e5c07b,fg=#111213"
set -gq copy-mode-current-match-style "bg=#7a96ff,fg=#111213,bold"
set -gq menu-style "bg=#1c1d1f,fg=#d0d0d0"
set -gq menu-selected-style "bg=#7a96ff,fg=#111213"
set -gq menu-border-style "fg=#55575c"
set -gq popup-style "bg=#1c1d1f,fg=#d0d0d0"
set -gq popup-border-style "fg=#55575c"
