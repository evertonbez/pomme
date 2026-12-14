#!/bin/bash
# Remove o GNOME (Fedora Workstation), mantendo o que o pomme usa.
# Encerra a sessão GNOME aberta: rode por SSH ou num TTY (Ctrl+Alt+F3).
# Pode rodar de novo: só remove o que ainda estiver instalado.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
list() { grep -v '^#' "$1" | grep -v '^[[:space:]]*$'; }

# Dependências que o pomme usa e não podem sair junto com o GNOME.
mapfile -t keep < <(list "$POMME_PATH/install/keep.packages")
sudo dnf mark user -y --skip-unavailable "${keep[@]}"

mapfile -t wanted < <(list "$POMME_PATH/install/remove-gnome.packages")
remove=()
for pkg in "${wanted[@]}"; do
  ! rpm -q --quiet "$pkg" || remove+=("$pkg")
done
if ((${#remove[@]})); then
  # O Fedora Workstation protege o gnome-shell.
  sudo dnf remove -y --setopt=protected_packages= "${remove[@]}"
fi
sudo rm -f /etc/dnf/protected.d/fedora-workstation.conf.rpmsave

# O greetd assume a tela (o GDM parou ao ser removido).
systemctl is-active --quiet greetd.service || sudo systemctl start greetd.service
