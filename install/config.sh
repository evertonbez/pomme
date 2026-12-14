#!/bin/bash
# Configuração do usuário (~/.config) a partir de config/.
# Pode rodar de novo: arquivos de ~/.config que já existem e são diferentes
# ganham uma cópia .bak-<data> antes de serem trocados.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
stamp=$(date +%Y%m%d-%H%M%S)

# Opção de teclado própria do Pomme (Shift + Caps Lock = Compose).
sudo mkdir -p /etc/xkb
sudo cp -r "$POMME_PATH/etc/xkb/." /etc/xkb/

# Configs do usuário.
cd "$POMME_PATH/config"
while IFS= read -r -d '' file; do
  rel=${file#./}
  dest="$HOME/.config/$rel"
  mkdir -p "$(dirname "$dest")"
  # shell.json is edited live (plugins, bar layout): only seed it.
  [[ $rel == pomme/shell.json && -f $dest ]] && continue
  # Zed is set up by install/zed.sh (only seeds, never overwrites).
  [[ $rel == zed/* ]] && continue
  if [[ -f $dest ]] && ! cmp -s "$file" "$dest"; then
    cp "$dest" "$dest.bak-$stamp"
  fi
  cp "$file" "$dest"
done < <(find . -type f -print0)

chmod +x "$POMME_PATH"/bin/*
bash "$POMME_PATH/bin/pomme-compat-setup"
echo "Configuração instalada."
