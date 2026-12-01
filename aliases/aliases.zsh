# Shell aliases, sourced from ~/.zshrc by install.sh.
# Add your own below. Reload with: source ~/.zshrc

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ll='ls -lAhG'

# Git
alias g='git'
alias gs='git status -sb'
alias gd='git diff'
alias gco='git checkout'
alias gl='git log --oneline --graph --decorate -20'

# Agents
alias cc='claude'

# Dotfiles
alias dotfiles='cd "$DOTFILES_DIR"'
alias reload='source ~/.zshrc'
