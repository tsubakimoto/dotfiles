#!/bin/bash
set -xe

INSTALL_DIR="$HOME/dotfiles/wsl"

cp -f $INSTALL_DIR/.bash_profile $HOME/.bash_profile
cp -f $INSTALL_DIR/.bashrc $HOME/.bashrc
cp -f $INSTALL_DIR/.profile $HOME/.profile
cp -f $INSTALL_DIR/.bash_aliases $HOME/.bash_aliases
cp -f $INSTALL_DIR/.gitconfig $HOME/.gitconfig
cp -f $INSTALL_DIR/.editorconfig $HOME/.editorconfig

#exec $SHELL -l
