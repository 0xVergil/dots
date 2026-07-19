PS1='\n\[\e[1;32m\]\w\[\e[0m\]\n❯ '
# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias grep='grep --color=auto'
alias code=codium
alias n3=nnn
alias f='yt-dlp -f'
alias F='yt-dlp -F'
alias mp=mousepad
alias graph="git log --graph --all --oneline --decorate"
alias tr=tree_clean
alias x="exit"
alias rem="gio trash"

alias gs="git status"

eval "$(zoxide init bash)"

codium() {
  command codium "$@" >/dev/null 2>&1 &
  disown # open VS Code in background
  exit   # close the shell → terminal closes
}

idea() {
  command idea "$@" >/dev/null 2>&1 &
  disown        # open IDEA in background
  exit          # close the shell → terminal closes
}

mkcd() {
    mkdir -p "$1" && cd "$1"
}

