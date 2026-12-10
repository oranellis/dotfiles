#
# ~/.bash_profile
#

# Additional $PATH locations

export PATH="$HOME/.local/bin:$PATH"

# SSH agent: use the GNOME keyring's agent (key passphrases come from the
# keyring, see unlock-keyring) unless one is already set, e.g. forwarded with
# ssh -A. gcr-ssh-agent on gnome-keyring 46+, the built-in agent before that.

if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
    for sock in "$XDG_RUNTIME_DIR/gcr/ssh" "$XDG_RUNTIME_DIR/keyring/ssh"; do
        if [ -S "$sock" ]; then
            export SSH_AUTH_SOCK="$sock"
            break
        fi
    done
    unset sock
fi

# Run bashrc

[[ -f ~/.bashrc ]] && . ~/.bashrc
