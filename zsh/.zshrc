HISTFILE=~/.history
HISTSIZE=10000
SAVEHIST=50000

setopt inc_append_history

autoload -Uz compinit
compinit

# Zsh plugins
source ~/.config/zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.config/zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.config/zsh/zsh-bat/zsh-bat.plugin.zsh
source ~/.config/zsh/zsh-vi-mode/zsh-vi-mode.zsh

# fnm
FNM_PATH="/home/adrian/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "`fnm env`"
fi

# Git aliases
alias ga="git add"
alias gst="git status"
alias gc="git commit"
alias gch="git checkout"
alias gp="git push"
alias gl="git pull"
alias gb="git branch"
alias gwl="git worktree list"
alias gwa="git worktree add"
alias gwr="git worktree remove"

# Eza aliases
alias ll="eza -l --icons"
alias la="eza -la --icons"
alias lr="eza -lR --icons"
alias lra="eza -laR --icons"
alias lt="eza -lT --icons --no-user --no-time --no-permissions --no-filesize"
alias lta="eza -laT --icons --no-user --no-time --no-permissions --no-filesize"
alias ls="eza --icons"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

eval "$(starship init zsh)"

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"

# opencode
export PATH=/home/adrian/.opencode/bin:$PATH

# development environments
alias dev-adrian="ssh adrian@192.168.70.38"

# pnpm
export PNPM_HOME="/home/adrian/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

export ANDROID_HOME=$HOME/Android/Sdk && export PATH=$PATH:$ANDROID_HOME/emulator && export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH="$HOME/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "$HOME/.vite-plus/env"

export SSH_AUTH_SOCK=~/.1password/agent.sock
