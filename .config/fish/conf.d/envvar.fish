status is-login || exit

### Define first, they're used by others
set -gx XDG_CACHE_HOME  "$HOME"/.cache
set -gx XDG_CONFIG_HOME "$HOME"/.config
set -gx XDG_DATA_HOME   "$HOME"/.local/share
set -gx XDG_STATE_HOME  "$HOME"/.local/state

# Defaults
set -gx EDITOR      nvim
set -gx VISUAL      nvim
set -gx TERMINAL    foot
set -gx MANPAGER    "nvim +Man!"
set -gx BROWSER     firefox-developer-edition

# XDG base directories
set -gx GNUPGHOME       "$XDG_DATA_HOME"/gnupg
set -gx CARGO_HOME      "$XDG_DATA_HOME"/cargo
set -gx RUSTUP_HOME     "$XDG_DATA_HOME"/rustup
set -gx CUDA_CACHE_PATH "$XDG_CACHE_HOME"/nv
set -gx PARALLEL_HOME   "$XDG_CONFIG_HOME"/parallel
set -gx PYTHON_HISTORY  "$XDG_STATE_HOME"/python_history
set -gx PYTHONUSERBASE  "$XDG_DATA_HOME"/python
set -gx IDF_TOOLS_PATH  "$XDG_DATA_HOME"/espressif
set -gx WINEPREFIX      "$XDG_DATA_HOME"/wineprefixes/default

# Fallback to X11 if wayland implementation is not available
set -gx QT_QPA_PLATFORM     "wayland;xcb"
# GTK themes. Some applications don't respect dconf =.=
set -gx GTK_THEME           "Adwaita:dark"
set -gx QT_STYLE_OVERRIDE   "Adwaita-Dark"

# Bin directories
fish_add_path -g "$CARGO_HOME"/bin
fish_add_path -g "$HOME"/.local/bin

# NOTE: machine specific variables!
# See https://wiki.archlinux.org/title/Hardware_video_acceleration#Configuration
set -gx VDPAU_DRIVER va_gl
set -gx ANV_VIDEO_DECODE 1

# NOTE: Fish shell does not source /etc/profile, ported
#       important ones from them and source them manually
## Append default paths
fish_add_path -aP /usr/local/sbin /usr/local/bin /usr/bin
## Load profiles from /etc/profile.d
### rustup
fish_add_path -aP /usr/lib/rustup/bin
### Android SDK setup (for flutter)
set -gx ANDROID_HOME        "/opt/android-sdk"
set -gx ANDROID_SDK_ROOT    "/opt/android-sdk"
fish_add_path -aP \
    "$ANDROID_HOME"/cmdline-tools/latest/bin \
    "$ANDROID_HOME"/platform-tools
### JRE
fish_add_path -aP "/usr/lib/jvm/default/bin"
