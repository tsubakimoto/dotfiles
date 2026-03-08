@echo off

set INSTALL_DIR=%USERPROFILE%\dotfiles\win

if not exist %INSTALL_DIR%\.bash_profile mklink %USERPROFILE%\.bash_profile %INSTALL_DIR%\.bash_profile
if not exist %INSTALL_DIR%\.bashrc mklink %USERPROFILE%\.bashrc %INSTALL_DIR%\.bashrc
if not exist %INSTALL_DIR%\.profile mklink %USERPROFILE%\.profile %INSTALL_DIR%\.profile
if not exist %INSTALL_DIR%\.bash_aliases mklink %USERPROFILE%\.bash_aliases %INSTALL_DIR%\.bash_aliases
if not exist %INSTALL_DIR%\.gitconfig mklink %USERPROFILE%\.gitconfig %INSTALL_DIR%\.gitconfig
if not exist %INSTALL_DIR%\.wslconfig mklink %USERPROFILE%\.wslconfig %INSTALL_DIR%\.wslconfig
if not exist %INSTALL_DIR%\.editorconfig mklink %USERPROFILE%\.editorconfig %INSTALL_DIR%\.editorconfig

cd %USERPROFILE%\.copilot
if exist skills rmdir /s /q skills
git clone https://github.com/tsubakimoto/skills skills
