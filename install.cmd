@echo off

set INSTALL_DIR=%USERPROFILE%\dotfiles\win
set COPILOT_DIR=%USERPROFILE%\.copilot

echo Installing dotfiles to %USERPROFILE%...
if not exist %USERPROFILE%\.bash_profile mklink %USERPROFILE%\.bash_profile %INSTALL_DIR%\.bash_profile
if not exist %USERPROFILE%\.bashrc mklink %USERPROFILE%\.bashrc %INSTALL_DIR%\.bashrc
if not exist %USERPROFILE%\.profile mklink %USERPROFILE%\.profile %INSTALL_DIR%\.profile
if not exist %USERPROFILE%\.bash_aliases mklink %USERPROFILE%\.bash_aliases %INSTALL_DIR%\.bash_aliases
if not exist %USERPROFILE%\.gitconfig mklink %USERPROFILE%\.gitconfig %INSTALL_DIR%\.gitconfig
if not exist %USERPROFILE%\.wslconfig mklink %USERPROFILE%\.wslconfig %INSTALL_DIR%\.wslconfig
if not exist %USERPROFILE%\.editorconfig mklink %USERPROFILE%\.editorconfig %INSTALL_DIR%\.editorconfig

echo Configuring GitHub Copilot CLI...
if not exist %COPILOT_DIR% exit /b
pwsh %INSTALL_DIR%\copilot\settings.ps1

echo Installing skills...
if exist %COPILOT_DIR%\skills rmdir /s /q %COPILOT_DIR%\skills
gh skill install anthropics/skills pptx --agent github-copilot --scope user
gh skill install anthropics/skills skill-creator --agent github-copilot --scope user
gh skill install tsubakimoto/skills --agent github-copilot --scope user
