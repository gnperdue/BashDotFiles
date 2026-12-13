# enable colors
export CLICOLOR=1
# set ls colors, see man page for definitions
#               1 2 3 4 5 6 7 8 9 1011
export LSCOLORS=Exfxcxdxbxegedabagacad

# Generic aliases
# `-g` flag -> "global", so these will expand anywhere
alias kinit="kinit -A"
alias h="history"
alias -g hless="history | less"
alias -g htail="history | tail"
alias lsp="ls"
alias ls="ls -Fh"
alias ll="ls -l"
alias kk="ll"
alias llt="ls -lrt"
alias dir="ls -l"
alias la="ls -a"
alias lsa="ls -al"
alias llh="ll -h"
alias l="ls"
alias cls="clear; ls"
alias rmd="rm *~"
alias s="source ~/.zshrc"
alias df="df -H"
alias du="du -h"
alias cmore="clear; more"

# PATH used here is the PATH we end up with in the script
alias chkpath="echo $PATH | tr \":\" \"\n\" | sort"

# no frills Vims
alias factoryvim="vim -u NONE -N"
alias bim="vim -u $HOME/Dropbox/UnixSettings/Vim/VimConfig/essential.vim"
#alias essentialvim="vim -u $HOME/.essential.vim"

# Functions
function console () {
if [[ $# > 0 ]]; then
  query=$(echo "$*"|tr -s ' ' '|')
  tail -f /var/log/system.log|grep -i --color=auto -E "$query"
else
  tail -f /var/log/system.log
fi
}

function hgrep () {
if [[ $# == 1 ]]; then
  history | grep $1 | grep -v grep
else
  history
fi
}

# path stuff
export PATH=$PATH:~/PersonalScripts:~/Dropbox/UnixSettings/LocalScripts
eval $(/opt/homebrew/bin/brew shellenv)
# completion: after brew shellenv, which adds Homebrew's completions to fpath
autoload -Uz compinit && compinit
# VSCode
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"


# Local stuff
source $HOME/.zshrc_local
