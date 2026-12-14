#!/bin/bash
# Instala o pomme num Fedora com um comando:
#   curl -fsSL https://raw.githubusercontent.com/evertonbez/pomme/main/boot.sh | bash
set -eEo pipefail

repo=${POMME_REPO:-evertonbez/pomme}
ref=${POMME_REF:-main}
dest="$HOME/.local/share/pomme"

command -v git &>/dev/null || sudo dnf install -y git

if [[ -d $dest/.git ]]; then
  git -C "$dest" pull --ff-only
else
  [[ ! -e $dest ]] || mv "$dest" "$dest.bak-$(date +%Y%m%d-%H%M%S)"
  git clone --branch "$ref" "https://github.com/$repo.git" "$dest"
fi

# Lê o teclado do terminal mesmo quando veio por curl | bash.
exec bash "$dest/install.sh" </dev/tty
