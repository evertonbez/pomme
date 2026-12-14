#!/bin/bash
# Desktop Quickshell: barra, menu, notificações, bloqueio. Pode rodar de novo.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export POMME_PATH PATH="$POMME_PATH/bin:$PATH"

list() { grep -v '^#' "$1" | grep -v '^[[:space:]]*$'; }

mapfile -t packages < <(list "$POMME_PATH/install/shell.packages")
sudo dnf install -y "${packages[@]}"

# O Quickshell do COPR é compilado contra uma versão exata da Qt. Quando o
# Fedora atualiza a Qt antes de o COPR recompilar, o dnf troca o Quickshell
# pela versão antiga do Fedora e o desktop não abre (tela preta). Trava os
# dois; para liberar quando o COPR acompanhar: sudo dnf versionlock clear
sudo dnf versionlock add quickshell qt6-qtbase qt6-qtbase-common qt6-qtbase-gui \
  qt6-qtdeclarative qt6-qtwayland qt6-qtsvg qt6-qtwayland-adwaita-decoration >/dev/null

# Senha da tela de bloqueio do Quickshell.
sudo install -m 644 "$POMME_PATH/etc/pam.d/pomme-lock-password" /etc/pam.d/pomme-lock-password

bash "$POMME_PATH/install/fonts.sh"

# Configs (inclui ~/.config/pomme/shell.json).
bash "$POMME_PATH/install/config.sh"

# Agente de pareamento Bluetooth (config/systemd/user/bt-agent.service).
systemctl --user daemon-reload
systemctl --user enable bt-agent.service

# Tema inicial: gera ~/.local/state/pomme/current/theme.
if [[ ! -d $HOME/.local/state/pomme/current/theme ]]; then
  pomme-theme-set tokyo-night || true
fi
