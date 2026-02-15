#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CMD="$CURRENT_DIR/scripts/tmux-copy-pane"

tmux_option() {
    local value
    value=$(tmux show-option -gqv "$1")
    echo "${value:-$2}"
}

capture_key=$(tmux_option "@copy-pane-key" "g")
menu_key=$(tmux_option "@copy-pane-menu-key" "G")

tmux bind-key -N "Copy pane output to clipboard" -T prefix "$capture_key" run-shell "$CMD"
tmux bind-key -N "Enter copy-pane mode (n: scrollback, h: head, t: tail)" -T prefix "$menu_key" switch-client -T copy-pane
tmux bind-key -N "Copy with scrollback lines" -T copy-pane n command-prompt -p "scrollback:" "run-shell \"$CMD -n %1\""
tmux bind-key -N "Copy first N lines (head)" -T copy-pane h command-prompt -p "head:" "run-shell \"$CMD -f %1\""
tmux bind-key -N "Copy last N lines (tail)" -T copy-pane t command-prompt -p "tail:" "run-shell \"$CMD -l %1\""
