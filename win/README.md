# dotfiles
```cmd
cd %USERPROFILE%
git clone https://github.com/tsubakimoto/dotfiles.git
mklink %USERPROFILE%\.bash_profile %USERPROFILE%\dotfiles\win\.bash_profile
mklink %USERPROFILE%\.bashrc %USERPROFILE%\dotfiles\win\.bashrc
mklink %USERPROFILE%\.profile %USERPROFILE%\dotfiles\win\.profile
mklink %USERPROFILE%\.bash_aliases %USERPROFILE%\dotfiles\win\.bash_aliases
mklink %USERPROFILE%\.gitconfig %USERPROFILE%\dotfiles\win\.gitconfig
mklink %USERPROFILE%\.wslconfig %USERPROFILE%\dotfiles\win\.wslconfig
mklink %USERPROFILE%\.editorconfig %USERPROFILE%\dotfiles\win\.editorconfig
```
