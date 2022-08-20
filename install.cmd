@echo off

mklink %USERPROFILE%\.bash_profile .\win\.bash_profile
mklink %USERPROFILE%\.bashrc .\win\.bashrc
mklink %USERPROFILE%\.profile .\win\.profile
mklink %USERPROFILE%\.bash_aliases .\win\.bash_aliases
mklink %USERPROFILE%\.gitconfig .\win\.gitconfig
mklink %USERPROFILE%\.wslconfig .\win\.wslconfig
mklink %USERPROFILE%\.editorconfig .\win\.editorconfig
