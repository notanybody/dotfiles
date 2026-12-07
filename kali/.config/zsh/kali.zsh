# Kali/Debian-specific zsh bits for the headless Pi.
#
# Debian ships these tools under different binary names, to avoid clashing
# with unrelated packages already using the short name.
alias bat="batcat"
alias fd="fdfind"

# No pacman/yay aliases exist yet in the shared aliases.zsh to mirror as apt
# equivalents -- nothing to add here for that (checked 2026-12-07).

# --- Generic helpers borrowed from omarchy/.config/zsh/omarchy.zsh ---
# These are not Hyprland/Omarchy-specific, just not yet promoted to the
# shared zsh/aliases.zsh package (would affect every machine; deferred).
if command -v zoxide &> /dev/null; then
  alias cd="zd"
  zd() {
    if (( $# == 0 )); then
      builtin cd ~ || return
    elif [[ -d $1 ]]; then
      builtin cd "$1" || return
    else
      if ! z "$@"; then
        echo "Error: Directory not found"
        return 1
      fi
      printf "\U000F17A9 "
      pwd
    fi
  }
fi

alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

n() { if [ "$#" -eq 0 ]; then command nvim . ; else command nvim "$@"; fi; }

alias g="git"
alias gcm="git commit -m"
alias gcam="git commit -a -m"
alias gcad="git commit -a --amend"

alias t="tmux attach || tmux new -s Work"

alias ff="fzf --preview 'batcat --style=numbers --color=always {}'"
alias eff='$EDITOR "$(ff)"'
sff() {
  if [ $# -eq 0 ]; then echo "Usage: sff <destination> (e.g. sff host:/tmp/)"; return 1; fi
  local file
  file=$(find . -type f -printf "%T@\t%p\n" | sort -rn | cut -f2- | ff) && [ -n "$file" ] && scp "$file" "$1"
}
