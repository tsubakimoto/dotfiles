# dotfiles

## Installation
```sh
cd ~
sudo apt-get install -y git
git config --global credential.helper "/mnt/c/Program\ Files/Git/mingw64/libexec/git-core/git-credential-manager-core.exe"
git clone https://github.com/tsubakimoto/dotfiles.git
chmod +x ./dotfiles/wsl/install.sh
./dotfiles/wsl/install.sh
```

## Update
```sh
cd ~/dotfiles
git pull origin master
chmod +x ./dotfiles/wsl/install.sh
./dotfiles/wsl/install.sh
```
