set -g fish_greeting ""

function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
		builtin cd -- "$cwd"
	end
	rm -f -- "$tmp"
end

function dv
    ddgr --unsafe -x --np $argv | v +"syntax on | set ft=rst wrap"
end

function ch
    curl cheat.sh/$argv[1]
end

function d
    date +"%m-%d %A %T"
end

function nh
    nohup $argv &>/dev/null &
end

function proxy
    set -Ux all_proxy socks5://127.0.0.1:16780
    set -Ux http_proxy http://127.0.0.1:16780
    set -Ux https_proxy http://127.0.0.1:16780
end

function nproxy
    set -e all_proxy
    set -e http_proxy
    set -e https_proxy
end


alias v nvim

# network
alias wlan='curl ifconfig.me'
alias ip="ifconfig | grep 'inet ' | grep -v 'inet 127.0.0.1' | cut -d ' ' -f 2"

# npm config
alias ncg='npm config get'
alias ncgr='npm config get registry'
alias ncs='npm config set'
alias ncsr="npm config set registry"
alias ncsrm="npm config set registry http://registry.npmmirror.com"
alias ncsrn="npm config set registry https://registry.npmjs.org"
alias ns="open 'https://npm-stat.com/'"

# ssh
## doc: https://docs.github.com/en/authentication/troubleshooting-ssh/using-ssh-over-the-https-port
# alias sshtp='ssh -T -p 443 git@ssh.github.com'
# alias ssht='ssh -T git@github.com'
alias dd='ddgr --unsafe -n 4 -x --np'


abbr gs git status
abbr ga git add
abbr gc git commit
abbr gp git push
abbr gpl git pull
abbr gplr git pull --rebase
abbr gl git log
abbr gd git difftool -y 

# Java
set -x JAVA_HOME /Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home

# Android SDK
set -x ANDROID_HOME $HOME/Library/Android/sdk
fish_add_path $ANDROID_HOME/emulator
fish_add_path $ANDROID_HOME/platform-tools
set -gx PATH /opt/homebrew/opt/imagemagick/bin $PATH

set -gx PATH $HOME/.ghcup/bin $PATH
fish_add_path "$HOME/Downloads/Visual Studio Code.app/Contents/Resources/app/bin"

# fnm (Node Version Manager)
fnm env --use-on-cd | source
