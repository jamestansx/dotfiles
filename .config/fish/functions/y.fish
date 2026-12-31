function y \
    --description "Yazi wrapper that change cwd on exit"
    # NOTE: use `Q` to quit without cd

    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"

    if read -z cwd < "$tmp"; and test -d "$cwd"; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end

    command rm -f -- "$tmp"
end
