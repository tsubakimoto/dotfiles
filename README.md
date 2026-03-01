# dotfiles
- `win` is "Git for Windows".
- `wsl` is WSL2 Ubuntu.

## Installation (Windows)
```bat
winget install --id Git.Git

cd %USERPROFILE%
git clone https://github.com/tsubakimoto/dotfiles.git

cd dotfiles\win
install.cmd
```

### Update
```bat
cd %USERPROFILE%\dotfiles
git pull origin master
cd win
install.cmd
```

## Installation (WSL)
```sh
sudo apt-get install -y git

cd ~
git clone https://github.com/tsubakimoto/dotfiles.git
chmod +x ~/dotfiles/wsl/install.sh
~/dotfiles/wsl/install.sh
```

### Update
```sh
cd ~/dotfiles
git pull origin master
chmod +x ~/dotfiles/wsl/install.sh
~/dotfiles/wsl/install.sh
```
