#!/bin/bash
# Zed: editor padrão do pomme, com tema que segue o tema ativo.
# Pode rodar de novo: não sobrescreve a configuração que você já tem.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"

# 1. Zed pelo instalador oficial (~/.local/zed.app), se faltar.
if [[ ! -x $HOME/.local/zed.app/bin/zed ]]; then
  curl -fsSL https://zed.dev/install.sh | sh
fi

# 2. O pomme chama o editor de "zeditor" (nome do pacote no Fedora/Arch).
mkdir -p "$HOME/.local/bin"
ln -sfn "$HOME/.local/zed.app/bin/zed" "$HOME/.local/bin/zed"
ln -sfn "$HOME/.local/zed.app/bin/zed" "$HOME/.local/bin/zeditor"

# 3. Configuração inicial (settings e atalhos): só copia o que ainda não existe.
mkdir -p "$cfg/zed"
for file in "$POMME_PATH"/config/zed/*; do
  dest="$cfg/zed/$(basename "$file")"
  [[ -e $dest ]] || cp "$file" "$dest"
done

# 4. Hook que regenera o tema "Pomme" do Zed a cada troca de tema, e o tema atual.
hook="$cfg/pomme/hooks/theme-set.d/zed-theme"
mkdir -p "$(dirname "$hook")"
install -m 755 "$POMME_PATH/config/pomme/hooks/theme-set.d/zed-theme" "$hook"
python3 "$POMME_PATH/default/zed/pomme-theme.py" || true

# 5. Zed como editor padrão ($EDITOR, atalhos, abrir arquivos de texto).
PATH="$HOME/.local/bin:$POMME_PATH/bin:$PATH" pomme-default-editor zed || true

echo "Zed pronto. Abra com: zed ."
