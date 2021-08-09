export LANG=ja_JP.UTF-8
#export TERM=xterm-256color
export CAKEPHP_ENV=development
export PS1='\W $ '

# aliases
## console
alias ls='ls -al --show-control-chars --color=always'
alias rm='rm -i'
alias tree="pwd;find . | sort | sed '1d;s/^\.//;s/\/\([^/]*\)$/|--\1/;s/\/[^/|]*/| /g'"
alias untar='tar -zxvf'
alias wget='wget -c'
alias getpass='openssl rand -base64 20'
alias ping='ping -c 5'
alias ipe='curl ipinfo.io/ip'
alias ipi='ipconfig getifaddr NIC'
alias c='clear'

## vagrant
alias vg='vagrant'
alias vgh='vg halt'
alias vgu='vg up'
alias vgs='vg ssh'
alias vgr='vg reload'
alias vgp='vg provision'
alias vgus='vg up && vg ssh'

## docker
alias drminone="docker images | awk '/<none/{print $3}' | xargs docker rmi"
alias dclean='docker volume rm $(docker volume ls -qf dangling=true)'
alias dclear='docker rm -f $(docker ps -aq)'
alias djenkins="docker run -p 8080:8080 -p 50000:50000 -v /$(pwd)/jenkins:/var/jenkins_home jenkins:2.60.2"
alias dm='docker-machine'
alias dc='docker-compose'
alias de='eval $(dm env)'

## other
alias code='"/c/Program Files/Microsoft VS Code/Code.exe"'
alias dlvsignore="dl https://github.com/github/gitignore/raw/master/VisualStudio.gitignore && mv VisualStudio.gitignore .gitignore"

# functions
## console
function dl() {
    command curl -L -O $1
}

## git
function gitprivate() {
    git config user.name "tsubakimoto"
    git config user.email "tkmbmbr@gmail.com"
    git config --list --local
}
function gitbusiness() {
    git config user.name "y-matsumura"
    git config user.email "y-matsumura@alterbooth.com"
    git config --list --local
}
function gitfetch() {
    git fetch $1 --prune
}

## azure
function az_cli_biz() {
    docker run -it --rm -v /$HOME/.azure/bizsparkplus:/root/.azure -v /$PWD:/data -w //data azuresdk/azure-cli-python
}
function az_cli_pri() {
    docker run -it --rm -v /$HOME/.azure/tkmbmbr:/root/.azure -v /$PWD:/data -w //data azuresdk/azure-cli-python
}

## development
function localdb() {
    docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd!" -p 11433:1433 --name $1 -d microsoft/mssql-server-linux:2017-latest
}
function kbcf() {
    export KUBECONFIG=$1
}

## bash parameter completion for the dotnet CLI
## https://docs.microsoft.com/ja-jp/dotnet/core/tools/enable-tab-autocomplete#bash
_dotnet_bash_complete()
{
  local word=${COMP_WORDS[COMP_CWORD]}

  local completions
  completions="$(dotnet complete --position "${COMP_POINT}" "${COMP_LINE}")"

  COMPREPLY=( $(compgen -W "$completions" -- "$word") )
}
complete -f -F _dotnet_bash_complete dotnet
