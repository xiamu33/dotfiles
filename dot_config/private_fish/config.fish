if status is-interactive
    # Commands to run in interactive sessions can go here
    if type -q starship
        starship init fish | source
    end
    if type -q fzf
        fzf --fish | source
    end
    if type -q zoxide
        zoxide init fish | source
    end
    if type -q atuin
        atuin init fish | source
    end
    if type -q mise
        mise activate fish | source
    end
    if type -q carapace
        carapace _carapace | source
    end

    set -gx EDITOR nvim
    if type -q less
        set -gx LESS -R
    end
    if type -q delta
        set -gx DELTA_PAGER less -R
    end

    # alias/abbr
    safe_alias sourcerc source $HOME/.config/fish/config.fish
    safe_alias eza "eza --icons --color-scale=age --git"
    safe_alias ls eza
    safe_alias l ls -al
    safe_alias ll ls -l
    safe_alias lt l --tree --git-ignore
    safe_alias cat bat
    safe_alias pn pnpm
    # safe_alias --no-wraps czia "chezmoi edit --apply"
    # safe_alias ya yazi
    abbr ca cargo
    abbr rsc rustc
    abbr rsup rustup
    abbr czi chezmoi
    abbr czia chezmoi edit --apply
    abbr czid chezmoi diff
    abbr lzg lazygit
    abbr zlj zellij

end

# pnpm
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
if not string match -q -- "$PNPM_HOME/bin" $PATH
    set -gx PATH "$PNPM_HOME/bin" $PATH
end
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
