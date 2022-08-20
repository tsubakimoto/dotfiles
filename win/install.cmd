@echo off

set DOTFILESDIR=%USERPROFILE%\dotfiles\win

mklink %USERPROFILE%\.bash_profile %DOTFILESDIR%\.bash_profile
mklink %USERPROFILE%\.bashrc %DOTFILESDIR%\.bashrc
mklink %USERPROFILE%\.profile %DOTFILESDIR%\.profile
mklink %USERPROFILE%\.bash_aliases %DOTFILESDIR%\.bash_aliases
mklink %USERPROFILE%\.gitconfig %DOTFILESDIR%\.gitconfig
mklink %USERPROFILE%\.wslconfig %DOTFILESDIR%\.wslconfig
