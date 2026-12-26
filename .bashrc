alias dot='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

alias t='tmux'
alias tas='tmux new -As'

alias cdnvim='cd ~/.config/nvim'
alias cdpi='cd ~/.pi/agent/'

if [ -f "$HOME/.bash_aliases" ]; then
  . "$HOME/.bash_aliases"
fi
