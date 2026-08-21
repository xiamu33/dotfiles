set -l PNPM_HOME "$HOME/.local/share/pnpm"
if test -d $PNPM_HOME
    # set -gx PNPM_HOME $PNPM_HOME
    set -gx PATH (string match -v -- $PNPM_HOME $PATH)
    set -gx PATH (string match -v -- "$PNPM_HOME/bin" $PATH)
    set -gx PATH "$PNPM_HOME/bin" $PNPM_HOME $PATH
end
