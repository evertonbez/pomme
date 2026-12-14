#!/bin/bash
KEYRING_DIR="$HOME/.local/share/keyrings"
# pomme: unencrypted default keyring, as in Omarchy. Boot logs in by itself
# (the disk password identifies the user), so there is no login password to
# unlock an encrypted one with; the LUKS disk encryption protects it at rest.
KEYRING_FILE="$KEYRING_DIR/Default_keyring.keyring"
DEFAULT_FILE="$KEYRING_DIR/default"

mkdir -p "$KEYRING_DIR"

if [[ ! -f $KEYRING_FILE ]]; then
  cat > "$KEYRING_FILE" <<EOF
[keyring]
display-name=Default keyring
ctime=$(date +%s)
mtime=0
lock-on-idle=false
lock-after=false
EOF
fi

if [[ ! -f $DEFAULT_FILE ]]; then
  cat > "$DEFAULT_FILE" <<EOF
Default_keyring
EOF
fi

chmod 700 "$KEYRING_DIR"
chmod 600 "$KEYRING_FILE"
chmod 644 "$DEFAULT_FILE"
