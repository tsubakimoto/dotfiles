# dotfiles
```cmd
cd %USERPROFILE%
git clone https://github.com/tsubakimoto/dotfiles.git
mklink %USERPROFILE%\.bash_profile %USERPROFILE%\dotfiles\.bash_profile
mklink %USERPROFILE%\.bashrc %USERPROFILE%\dotfiles\.bashrc
mklink %USERPROFILE%\.profile %USERPROFILE%\dotfiles\.profile
mklink %USERPROFILE%\.bash_aliases %USERPROFILE%\dotfiles\.bash_aliases
mklink %USERPROFILE%\.gitconfig %USERPROFILE%\dotfiles\.gitconfig
mklink %USERPROFILE%\.wslconfig %USERPROFILE%\dotfiles\.wslconfig
```
