# Kali Pi zsh: mirrors zsh/.zshrc minus the Omarchy toolkit + mise.
# Entered as a normal zsh login shell over SSH (chsh -s /usr/bin/zsh).

# PATH first, so starship/zoxide/fzf/eza/yazi in ~/.local/bin are found
export PATH="$HOME/.local/bin:$PATH"

# sudo's secure_path doesn't include ~/.local/bin, so give sudoedit nvim's full path
export SUDO_EDITOR="$HOME/.local/bin/nvim"

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt share_history

# Completion
autoload -Uz compinit && compinit -C

# Zap
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"

plug "zsh-users/zsh-syntax-highlighting"
plug "zsh-users/zsh-autosuggestions"

# Aliases (shared file)
source ~/.config/zsh/aliases.zsh

# Kali/Debian-specific bits (batcat/fdfind aliases, generic helpers borrowed
# from omarchy.zsh pending a shared-package move -- see MIGRATION.md notes)
source ~/.config/zsh/kali.zsh

# bat/man look (from omarchy.zsh)
export BAT_THEME=ansi
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

# Starship
export STARSHIP_CONFIG="$HOME/.config/starship-kali.toml"
eval "$(starship init zsh)"

# Zoxide
eval "$(zoxide init zsh)"

# fzf
eval "$(fzf --zsh)"

# Fastfetch
fastfetch

# Created by `pipx` on 2026-12-07 18:28:01
export PATH="$PATH:/home/kali/.local/bin"
