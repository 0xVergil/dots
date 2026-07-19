#Enable kitty shell integration for fish
if test -n "$KITTY_INSTALLATION_DIR"
    set -gx KITTY_SHELL_INTEGRATION enabled
    function __kitty_cwd --on-variable PWD
        command kitty @ set-window-cwd "$PWD" >/dev/null 2>&1
    end
end

