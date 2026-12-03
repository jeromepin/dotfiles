alias cat="bat"
alias ls="eza"
alias la="ls -la"
alias sl="ls"
alias ll="ls -l"
alias rm="rm -f"
alias grep="grep --color=auto"
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias tree="tree --dirsfirst -aAC"
alias less="less -r"
alias apt="sudo apt"
alias grep='rg'
alias k="kubectl"
alias kx="kubectx"
alias kn="kubens"
alias s="sshrc -A -l root"
alias vim="nvim"
alias pip="python3 -m pip"
alias delta="delta --side-by-side --line-numbers"
alias gcm='git checkout (git symbolic-ref refs/remotes/origin/HEAD --short | string replace origin/ "")'
alias dotfiles="cd $HOME/git/github/jeromepin/dotfiles"

# ctrl-e shows a list of repositories found in ~/git/github and cd on the selected one
bind ctrl-e "cd ~/git/github/\$(find ~/git/github -type d -depth 2 -prune | sed \"s|^$HOME/git/github/||\" | fzf)" repaint
