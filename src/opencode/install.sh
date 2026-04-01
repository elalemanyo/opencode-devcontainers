#!/bin/sh

# Function to mount OpenCode files - will be injected into shell rc files
OPENCODE_AUTH_FUNCTION='
_opencode_copy_if_newer() {
    local mounted_file="$1"
    local target_dir="$2"
    local target_file="$3"

    if [ -f "$mounted_file" ] && ([ ! -f "$target_file" ] || [ "$mounted_file" -nt "$target_file" ]); then
        mkdir -p "$target_dir" 2>/dev/null
        cp "$mounted_file" "$target_file" 2>/dev/null
        chmod 600 "$target_file" 2>/dev/null
    fi
}

_opencode_mount_files() {
    _opencode_copy_if_newer "/mnt/opencode-auth.json" "${HOME}/.local/share/opencode" "${HOME}/.local/share/opencode/auth.json"
    _opencode_copy_if_newer "/mnt/opencode-opencode.json" "${HOME}/.config/opencode" "${HOME}/.config/opencode/opencode.json"
    _opencode_copy_if_newer "/mnt/opencode-tui.json" "${HOME}/.config/opencode" "${HOME}/.config/opencode/tui.json"
}

_opencode_mount_files
'

BASHRC_PATH="/home/${_REMOTE_USER}/.bashrc"
echo "$OPENCODE_AUTH_FUNCTION" >> "$BASHRC_PATH"

ZSHRC_PATH="/home/${_REMOTE_USER}/.zshrc"
echo "$OPENCODE_AUTH_FUNCTION" >> "$ZSHRC_PATH"

# Install opencode
su - "$_REMOTE_USER" -c "curl -fsSL https://opencode.ai/install | bash"
