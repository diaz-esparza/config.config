unbind C-b
set -g prefix C-Space
bind -N "Send prefix" C-Space send-prefix

bind -N "Previous window" -n M-H previous-window
bind -N "Next window" -n M-L next-window

setw -g mode-keys vi
bind -N "Begin selection" -T copy-mode-vi v send-keys -X begin-selection
bind -N "Toggle rectangle selection" -T copy-mode-vi C-v send-keys -X rectangle-toggle
bind -N "Copy selection" -T copy-mode-vi y send-keys -X copy-selection-and-cancel

bind -N "Split pane vertically in current directory" '"' split-window -v -c "#{pane_current_path}"
bind -N "Split pane horizontally in current directory" '%' split-window -h -c "#{pane_current_path}"
