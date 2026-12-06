# Drop-in for ~/.config/fish/conf.d/xdg.fish
# conf.d is sourced before config.fish, so these are set before anything else (e.g. mise) reads them.

# Respect values already set by the environment (e.g. a parent process or launchd), otherwise fall back to the spec
# defaults. macOS sets none of these natively, so most tools would otherwise write to ~/Library or dotfiles in $HOME.
set -q XDG_CONFIG_HOME || set -gx XDG_CONFIG_HOME $HOME/.config
set -q XDG_DATA_HOME || set -gx XDG_DATA_HOME $HOME/.local/share
set -q XDG_STATE_HOME || set -gx XDG_STATE_HOME $HOME/.local/state
set -q XDG_CACHE_HOME || set -gx XDG_CACHE_HOME $HOME/.cache

# Fish treats the *_DIRS variables as path lists, so these are exported colon-joined automatically.
# Homebrew may not be installed yet (e.g. on a fresh machine), so only add directories that exist.
if not set -q XDG_DATA_DIRS
    set -l data_dirs
    for dir in /opt/homebrew/share /usr/share
        test -d $dir && set -a data_dirs $dir
    end
    set -gx XDG_DATA_DIRS $data_dirs
end

if not set -q XDG_CONFIG_DIRS
    set -l config_dirs
    for dir in /opt/homebrew/etc/xdg /etc/xdg
        test -d $dir && set -a config_dirs $dir
    end
    # The spec's default is /etc/xdg even if it doesn't exist, so keep a non-empty value.
    set -q config_dirs[1] || set config_dirs /etc/xdg
    set -gx XDG_CONFIG_DIRS $config_dirs
end

# There is no /run/user/$UID on macOS. $TMPDIR is already per-user and cleaned by the OS, which is the closest match
# to the spec's lifetime requirements. The spec requires mode 0700, so enforce it rather than trusting the parent.
if not set -q XDG_RUNTIME_DIR && set -q TMPDIR
    set -gx XDG_RUNTIME_DIR (string trim --right --chars=/ $TMPDIR)/xdg-runtime
    mkdir -p $XDG_RUNTIME_DIR && chmod 700 $XDG_RUNTIME_DIR
end

# Tools won't create these on their own, and some fail instead of falling back when the parent directory is missing.
for dir in $XDG_CONFIG_HOME $XDG_DATA_HOME $XDG_STATE_HOME $XDG_CACHE_HOME
    test -d $dir || mkdir -p $dir
end
