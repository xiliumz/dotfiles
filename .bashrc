alias dot='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

alias t='tmux'
alias tas='tmux new -As'

alias cdnvim='cd ~/.config/nvim'
alias cdpi='cd ~/.pi/agent/'

if [ -f "$HOME/.bash_aliases" ]; then
  . "$HOME/.bash_aliases"
fi

if [ -n "$PS1" ]; then
  if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then
    PROMPT_COLOR="1;31m"
    ((UID)) && PROMPT_COLOR="1;32m"
    if [ -n "$INSIDE_EMACS" ]; then
      PS1="\n\[\033[$PROMPT_COLOR\]\w:\[\033[0m\]\n\[\033[$PROMPT_COLOR\]\\$\[\033[0m\] "
    else
      PS1="\n\[\e]0;\w\a\]\[\033[$PROMPT_COLOR\]\w:\[\033[0m\]\n\[\033[$PROMPT_COLOR\]\\$\[\033[0m\] "
    fi
  else
    PS1="\n\w:\n\\$ "
  fi
fi
