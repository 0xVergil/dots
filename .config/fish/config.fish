if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -g fish_greeting ""

#aliases
alias ls=eza
alias mcn=macchina
alias code=codium
alias f='yt-dlp -f'
alias F='yt-dlp -F'
alias n3=nnn
alias picker=gcolor3
alias mp 'mousepad'
alias x=exit
alias del="gio trash"
alias v 'vim'
alias nv 'nvim'
alias larp 'cmatrix'
alias zat 'zathura'
alias dmeta 'exiftool -all= -overwrite_original'
#maven

#tools
function silence
    ffmpeg -i $argv[1] -an -c:v copy vid$argv[1]
end

#C
# alias made 'gcc $1 -o $1.out && ./$1.out'

#git
alias gs='git status'
alias ga='git add'
alias gcl='git clone'
alias name='git config user.name'
alias email='git config user.email'

zoxide init fish | source

set -gx PATH $HOME/bin $PATH
fnm env --use-on-cd | source

set -Ux PYENV_ROOT $HOME/.pyenv
fish_add_path $PYENV_ROOT/bin
pyenv init - | source

# Created by `pipx` on 2026-07-09 13:14:47
set PATH $PATH /home/road/.local/bin
