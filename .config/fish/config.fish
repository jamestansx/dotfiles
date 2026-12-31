status is-interactive || exit

if status is-login
    if test -z "$WAYLAND_DISPLAY" -a "$XDG_VTNR" = 1
        exec niri-session -l
    end
end

set -g fish_key_bindings fish_hybrid_key_bindings
