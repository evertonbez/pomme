#!/bin/bash
# Plugins da comunidade (marketplace do Omarchy 4) listados em plugins.list.
# Só baixa; o shell.json do pomme já diz onde cada um aparece na barra.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dir="$HOME/.config/pomme/plugins"
mkdir -p "$dir"

while read -r name url; do
  [[ -z $name || $name == \#* ]] && continue
  if [[ -d $dir/$name/.git ]]; then
    git -C "$dir/$name" pull -q --ff-only || true
  else
    git clone -q --depth 1 "$url" "$dir/$name"
  fi
done <"$POMME_PATH/install/plugins.list"
