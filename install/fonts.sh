#!/bin/bash
# Fontes: JetBrainsMono Nerd Font (ícones da barra e do terminal), que não
# existe nos repositórios do Fedora, e a fonte de ícones do pomme.
set -eEo pipefail
POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fonts="$HOME/.local/share/fonts"
mkdir -p "$fonts"
if ! fc-list | grep -q "JetBrainsMono Nerd Font"; then
  tmp=$(mktemp -d)
  curl -fsSL -o "$tmp/JetBrainsMono.tar.xz" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
  mkdir -p "$fonts/JetBrainsMonoNerd"
  tar -xJf "$tmp/JetBrainsMono.tar.xz" -C "$fonts/JetBrainsMonoNerd"
  rm -rf "$tmp"
fi
cp "$POMME_PATH/default/fonts/pomme/pomme.ttf" "$fonts/pomme.ttf"
fc-cache -f "$fonts" >/dev/null
