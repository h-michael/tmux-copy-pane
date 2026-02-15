#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CMD="$CURRENT_DIR/scripts/tmux-copy-pane"

tmux_option() {
    local value
    value=$(tmux show-option -gqv "$1")
    echo "${value:-$2}"
}

capture_key=$(tmux_option "@copy-pane-key" "g")
menu_key=$(tmux_option "@copy-pane-menu-key" "C-g")

tmux bind-key -N "Copy pane output to clipboard" -T prefix "$capture_key" run-shell "$CMD"
tmux bind-key -N "Enter copy-pane mode (n: scrollback, t: top, b: bottom)" -T prefix "$menu_key" switch-client -T copy-pane
tmux bind-key -N "Copy visible + N lines of history" -T copy-pane n command-prompt -p "visible + N lines of history:" "run-shell \"$CMD -n %1\""
tmux bind-key -N "Copy top N lines" -T copy-pane t command-prompt -p "top N lines:" "run-shell \"$CMD -t %1\""
tmux bind-key -N "Copy bottom N lines" -T copy-pane b command-prompt -p "bottom N lines:" "run-shell \"$CMD -b %1\""
