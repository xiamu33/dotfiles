set -l FNM_PATH "$HOME/.local/share/fnm"
if test -d $FNM_PATH
    # set -gx FNM_PATH $FNM_PATH
    set -gx PATH (string match -v -- $FNM_PATH $PATH)
    set -gx PATH $FNM_PATH $PATH
    # fnm env --use-on-cd --shell fish | source
end
