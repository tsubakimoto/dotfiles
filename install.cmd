@echo off

set INSTALL_DIR=%USERPROFILE%\dotfiles\win

mklink %USERPROFILE%\.bash_profile %INSTALL_DIR%\.bash_profile
mklink %USERPROFILE%\.bashrc %INSTALL_DIR%\.bashrc
mklink %USERPROFILE%\.profile %INSTALL_DIR%\.profile
mklink %USERPROFILE%\.bash_aliases %INSTALL_DIR%\.bash_aliases
mklink %USERPROFILE%\.gitconfig %INSTALL_DIR%\.gitconfig
mklink %USERPROFILE%\.wslconfig %INSTALL_DIR%\.wslconfig
mklink %USERPROFILE%\.editorconfig %INSTALL_DIR%\.editorconfig
