# Night Light for tmux
# https://github.com/arvindchoudhary33/night-light.nvim

set -g status-style "bg=#ebd89d,fg=#1a1a1a"
set -g status-left "#[fg=#f5e4ad,bold,bg=#{?client_prefix,#7a4f00,#1f3fbf}] #S #[default] "
set -g status-right "#[fg=#57585e]%H:%M "
set -g window-status-separator ""
set -g window-status-format "#[fg=#57585e] #I:#W "
set -g window-status-current-format "#[fg=#1a1a1a,bold] #I:#W "

set -g pane-border-style "fg=#aea589"
set -g pane-active-border-style "fg=#1f3fbf"
set -g message-style "bg=#ebd89d,fg=#1a1a1a"
set -g message-command-style "bg=#ebd89d,fg=#1a1a1a"
set -g mode-style "bg=#cec6b0,fg=#1a1a1a"
set -g clock-mode-colour "#1f3fbf"
set -g display-panes-colour "#aea589"
set -g display-panes-active-colour "#1f3fbf"

# Newer tmux only; -q skips them quietly on older versions.
set -gq copy-mode-match-style "bg=#e5c07b,fg=#1a1a1a"
set -gq copy-mode-current-match-style "bg=#1f3fbf,fg=#f5e4ad,bold"
set -gq menu-style "bg=#ebd89d,fg=#1a1a1a"
set -gq menu-selected-style "bg=#1f3fbf,fg=#f5e4ad"
set -gq menu-border-style "fg=#aea589"
set -gq popup-style "bg=#ebd89d,fg=#1a1a1a"
set -gq popup-border-style "fg=#aea589"
