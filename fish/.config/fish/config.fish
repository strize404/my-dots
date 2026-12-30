if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -g fish_key_bindings fish_vi_key_bindings
set -g fish_greeting

alias nd='nix develop --command fish'
alias ns="nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history"
alias fv="fzf -m --preview 'bat --color=always {}' --bind 'enter:become(nvim {+})'"
alias fp='fzf -m --preview="bat --color=always {}"'
alias lt='eza -T -L1 --icons'
alias ltt='eza -T -L2 --icons'
alias lt3='eza -T -L3 --icons'
alias c='clear'
alias y='yazi'
alias nv='nvim'
alias lg='lazygit'
alias gc='git clone'

function nsl
    nix-shell -p $argv --command fish
end

for mode in default insert
    bind -M $mode ctrl-i '' # disable ctrl i tab Commands
    bind -M $mode alt-c 'clear; commandline -f repaint'
    bind -M $mode alt-y 'yazi; set fish_bind_mode $fish_bind_mode; commandline -f repaint'
    bind -M $mode alt-l 'lazygit; set fish_bind_mode $fish_bind_mode; commandline -f repaint'
    bind -M $mode alt-v "fzf -m --preview 'bat --color=always {}' --bind 'enter:become(nvim {+})'; set fish_bind_mode $fish_bind_mode; commandline -f repaint"
end

atuin init --disable-up-arrow fish | source

export EDITOR=nvim
export VISUAL=nvim
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Start tmux (skip if already inside one)
if not set -q TMUX
    tmux
end
