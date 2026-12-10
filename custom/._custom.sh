# vytdev.
# . ~/._custom.sh
#



_custom_cmd='. ~/._custom.sh   #<-- source ._custom.sh (@vytdev)'
if ! grep -Fxq "$_custom_cmd" ~/.bashrc; then
  echo "$_custom_cmd" >> ~/.bashrc
  echo '._custom.sh will be auto-sourced next time' >&2
fi


# editor
export EDITOR=nvim
export VISUAL=$EDITOR

# pager
export PAGER=less
export LESS='-R'

# git stuff
export GIT_PAGER=$PAGER
export GIT_EDITOR=$EDITOR

# add a path to PATH, prevent duplicates
caddpath() {
  case ":$PATH:" in
    *:"$1":*) ;;          # skip if already there
    '::') PATH="$1" ;;    # don't add a colon if it's empty
    *) PATH="$1:$PATH" ;; # prepend to PATH
  esac
}

caddpath "$HOME/.local/bin"

# additional user-defined binary paths
test -d "$HOME/bin" && caddpath "$HOME/bin"


# ignore non-interactive shells
case $- in
  *i*) ;;
  *) return;;
esac

# GPG needs terminal
export GPG_TTY=$(tty)

# command history
HISTSIZE=5000
HISTFILESIZE=10000
HISTCONTROL=ignoredups:erasedups
HISTIGNORE='ls:cd:pwd:exit:clear:l:la:ll'
shopt -s histappend

# enable color support for ls
if command -v dircolors >/dev/null 2>&1; then
  test -r $HOME/.dircolors &&
    eval "$(dircolors -b $HOME/.dircolors)" ||
    eval "$(dircolors -b)"

  alias ls='ls --color=auto'
  #alias dir='dir --color=auto'
  #alias vdir='vdir --color=auto'

  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi

# cd aliases
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# ls aliases
alias l='ls -lFhv --group-directories-first'
alias la='ls -alFhv --group-directories-first'
alias ll='ls -trlFh'

# hot git cmds
alias gs='git status'
alias gg='git log'
alias gd='git diff'
alias gdd='git diff --staged'

# other aliases
alias dfa='df -ahT'

# make a new dir and cd into it
mkcd() {
  mkdir -p "$1" &&
    cd "$1"
}

# change the terminal title
chtitle() {
  printf "\033]0;%s\033\\" "$1"
}
