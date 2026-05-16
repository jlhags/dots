# source ~/.config/fish/secrets.fish
source ~/.config/fish/key-bindings.fish
source ~/.config/fish/tokyonight.fish
set -gx theme_nerd_fonts yes 
set -gx EDITOR nvim

set -gx MANPAGER 'nvim +Man!'

## aliases
alias ducks="du -ch -d 1 | sort -hr"
alias ducks="du -ch -d 1 | sort -hr"
alias fbat='fzf --preview "bat --color=always {}" --bind shift-up:preview-page-up,shift-down:preview-page-down'
alias fnano='nano $(fzf --preview "bat --color=always {}")'
alias fnvim='nvim $(fzf --preview "bat --color=always {}")'
alias nano='nvim'
alias ftmux='tmux attach-session -t $(tmux list-sessions | sed -E \'s/:.*$//\' | grep -v \"^$(tmux display-message -p \'#S\')\\$\\" | fzf --reverse)'
#alias grep="ripgrep"
alias yl='lazygit -g ~/.local/share/yadm/repo.git'
alias ftldr='tldr --list | fzf --preview "tldr {1} --c" --preview-window=right,70% | xargs tldr'
alias ds="~/bin/dev_session.fish"
alias cfg="nvim ~/.config"
alias jc='rm -rf .classpath .settings/ .vscode/ .project'

## abbreviations
abbr -a -- dcu 'docker compose up' 
abbr -a -- dcd 'docker compose down' 
abbr -a -- dc 'docker compose' 
abbr -a -- dcud 'docker compose up -d' 
abbr -a -- gco 'git checkout' 
abbr -a -- z 'zellij'
abbr -a -- za 'zellij attach'
abbr -a -- zda 'zellij delete-all-sessions' 
abbr -a -- zka 'zellij kill-all-sessions' 
abbr -a -- zx 'zellij a --create default'
abbr -a -- rc 'rofi -show calc -modi calc -no-show-match -no-sort'
abbr -a -- ht 'history --show-time=\'%F %T | \' | bat --language fish'
starship init fish | source

function on_fish_bind_mode --on-variable fish_bind_mode
    set --global --export vi_mode_symbol ""
    set --local color
    set --local char
    if test "$fish_key_bindings" = fish_vi_key_bindings
        switch $fish_bind_mode
            case default
                set color blue
                set symbol N
            case insert
                set color green
                set symbol I
            case replace replace_one
                set color green
                set symbol R
            case visual
                set color brmagenta
                set symbol V
            case '*'
                set color cyan
                set symbol "?"
        end
        set vi_mode_symbol (set_color -b "#1d2230")(set_color -o $color)""(set_color -b $color)(set_color -o black)" $symbol "(set_color normal)
    end
end
