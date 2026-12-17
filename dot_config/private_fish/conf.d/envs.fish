# conf.d is sourced before config.fish, so these are set before anything else (e.g. mise) reads them.
# Blocks are sorted alphabetically internally and by dependencies per block.
# General
set -gx DESKTOP $HOME/Desktop
set -gx DOWNLOADS $HOME/Downloads/
set -gx EDITOR "nvim"
set -gx EZA_COLORS "uu=0:gu=0:uR=31:gR=31:da=38;5;248:oc=0" # See https://github.com/eza-community/eza/blob/main/man/eza_colors.5.md
set -gx KUBECOLOR_OBJ_FRESH "8h"
set -gx LESSHISTFILE "/dev/null"
set -gx PAGER "less -FRX"

# XDG Base Directory Spec lite
# Respect values already set by the environment (e.g. a parent process or launchd), otherwise fall back to the spec
# defaults. macOS sets none of these natively, so most tools would otherwise write to ~/Library or dotfiles in $HOME.
set -q XDG_CACHE_HOME || set -gx XDG_CACHE_HOME $HOME/.cache
set -q XDG_CONFIG_HOME || set -gx XDG_CONFIG_HOME $HOME/.config
set -q XDG_DATA_HOME || set -gx XDG_DATA_HOME $HOME/.local/share
set -q XDG_STATE_HOME || set -gx XDG_STATE_HOME $HOME/.local/state
# Tools won't create these on their own, and some fail instead of falling back when the parent directory is missing.
for dir in $XDG_CONFIG_HOME $XDG_DATA_HOME $XDG_STATE_HOME $XDG_CACHE_HOME
    test -d $dir || mkdir -p $dir
end

# Env vars with dependencies
set -gx GIT_CONFIG_GLOBAL $XDG_CONFIG_HOME/git/.gitconfig
set -gx GOMODCACHE $XDG_CACHE_HOME/go/pkg/mod
set -gx GOPATH $XDG_DATA_HOME/go
set -gx LIMA_HOME $XDG_DATA_HOME/lima
