#!/usr/bin/env bash
set -euo pipefail

tmux_dir="$HOME/.tmux"
tpm_dir="$tmux_dir/plugins/tpm"

[ -d "$tpm_dir" ] || git clone https://github.com/tmux-plugins/tpm "$tpm_dir"

ln -sfn "$tmux_dir/.tmux.conf" "$HOME/.tmux.conf"

"$tpm_dir/bin/install_plugins"
