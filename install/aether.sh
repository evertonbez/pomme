#!/bin/bash
# Aether (omacom/aether): gera temas a partir de um papel de parede.
# Binário oficial do GitHub em ~/.local/bin; roda pela compatibilidade
# omarchy → pomme (pomme-version, ~/.config/omarchy/themes).
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
rpm -q webkit2gtk4.1 &>/dev/null || sudo dnf install -y webkit2gtk4.1

arch=$(uname -m)
case $arch in
  x86_64) asset=aether-linux-amd64 ;;
  aarch64) asset=aether-linux-arm64 ;;
  *) echo "Arquitetura não suportada: $arch" >&2; exit 1 ;;
esac

mkdir -p "$HOME/.local/bin"
curl -fL --progress-bar -o "$HOME/.local/bin/aether.new" \
  "https://github.com/omacom/aether/releases/latest/download/$asset"
chmod +x "$HOME/.local/bin/aether.new"
mv "$HOME/.local/bin/aether.new" "$HOME/.local/bin/aether"

bash "$POMME_PATH/bin/pomme-compat-setup"
