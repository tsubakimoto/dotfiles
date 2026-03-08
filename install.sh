#!/bin/bash
set -xe

cp -f ./wsl/.bash_profile $HOME/.bash_profile
cp -f ./wsl/.bashrc $HOME/.bashrc
cp -f ./wsl/.profile $HOME/.profile
cp -f ./wsl/.bash_aliases $HOME/.bash_aliases
cp -f ./wsl/.gitconfig $HOME/.gitconfig
cp -f ./wsl/.editorconfig $HOME/.editorconfig
cp -f ./wsl/.vimrc $HOME/.vimrc

cd "$HOME/.copilot"
if [ -d skills ]; then
  rm -rf skills
fi
git clone https://github.com/tsubakimoto/skills skills

exec $SHELL -l
