set -l CARGO_BIN "$HOME/.cargo/bin"
if test -d $CARGO_BIN
    set -gx PATH (string match -v -- $CARGO_BIN $PATH)
    set -gx PATH $CARGO_BIN $PATH
end
