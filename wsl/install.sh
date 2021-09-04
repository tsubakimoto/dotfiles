#!/bin/bash
set -x

cp -f ~/dotfiles/wsl/.bash_profile ~/.bash_profile
cp -f ~/dotfiles/wsl/.bashrc ~/.bashrc
cp -f ~/dotfiles/wsl/.profile ~/.profile
cp -f ~/dotfiles/wsl/.bash_aliases ~/.bash_aliases
cp -f ~/dotfiles/wsl/.gitconfig ~/.gitconfig

exec $SHELL -l
