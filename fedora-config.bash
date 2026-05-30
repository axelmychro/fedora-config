#!/usr/bin/env bash
set -euo pipefail

bash_dir="$HOME/fedora-config/home/axel/config/bash"
function_dir="$bash_dir/function"
ln -sfn $bash_dir/bash_profile.bash $HOME/.bash_profile
ln -sfn $bash_dir/bashrc.bash $HOME/.bashrc
ln -sfn $bash_dir/bash_logout.bash $HOME/.bash_logout

mkdir -p $HOME/.bashrc.d
ln -sfn $function_dir/daily.bash $HOME/.bashrc.d/daily.bash
