#!/bin/bash
# Hyprland (COPR lionheartp/Hyprland) e o que ele precisa. Pode rodar de novo.
set -eEo pipefail

INSTALL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

list() { grep -v '^#' "$1" | grep -v '^[[:space:]]*$'; }

while read -r repo; do
  sudo dnf copr enable -y "$repo"
done < <(list "$INSTALL_DIR/copr.repos")

mapfile -t packages < <(list "$INSTALL_DIR/hyprland.packages")
sudo dnf install -y "${packages[@]}"
