# parents-box zsh: mirrors zsh/.zshrc minus Omarchy toolkit + mise/fastfetch.
# Headless admin box, reached only over Tailscale SSH.
# Never stow parents-box/ on any other machine.

export PATH="$HOME/.local/bin:$PATH"
export SUDO_EDITOR="$HOME/.local/bin/nvim"

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt share_history

autoload -Uz compinit && compinit -C

[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"

plug "zsh-users/zsh-syntax-highlighting"
plug "zsh-users/zsh-autosuggestions"

source ~/.config/zsh/aliases.zsh

export BAT_THEME=ansi
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

export STARSHIP_CONFIG="$HOME/.config/starship-parents-box.toml"
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(fzf --zsh)"

fastfetch
