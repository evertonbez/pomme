#!/bin/bash
# Apps e ferramentas (escolhidos da lista do Omarchy 4). Pode rodar de novo.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export POMME_PATH PATH="$POMME_PATH/bin:$PATH"
list() { grep -v '^#' "$1" | grep -v '^[[:space:]]*$'; }
fedora=$(rpm -E %fedora)

# RPM Fusion (ffmpeg completo, driver de vídeo da Intel para gravar a tela).
if ! rpm -q rpmfusion-free-release &>/dev/null; then
  sudo dnf install -y \
    "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$fedora.noarch.rpm" \
    "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$fedora.noarch.rpm"
fi
if rpm -q ffmpeg-free &>/dev/null; then
  sudo dnf swap -y ffmpeg-free ffmpeg --allowerasing
fi

# COPRs e repositório do Chrome.
while read -r repo; do sudo dnf copr enable -y "$repo"; done < <(list "$POMME_PATH/install/apps.copr")
sudo dnf config-manager setopt google-chrome.enabled=1

mapfile -t packages < <(list "$POMME_PATH/install/apps.packages")
sudo dnf install -y "${packages[@]}"

# Docker para o usuário.
sudo systemctl enable --now docker
getent group docker | grep -qw "$USER" || sudo usermod -aG docker "$USER"
sudo systemctl enable --now cups bluetooth

# Flathub completo (o Fedora vem com uma lista filtrada) e apps Flatpak.
sudo flatpak remote-modify --no-filter --enable flathub
mapfile -t flatpaks < <(list "$POMME_PATH/install/apps.flatpak")
sudo flatpak install -y --noninteractive flathub "${flatpaks[@]}"

# Ferramentas globais pelo mise (Node, Claude Code, Playwright CLI).
mapfile -t tools < <(list "$POMME_PATH/install/apps.mise")
mise use -g --yes "${tools[@]}"

# Bash no estilo do Omarchy (o ~/.bashrc antigo fica como .bak-<data>).
if [[ -f $HOME/.bashrc ]] && ! cmp -s "$POMME_PATH/default/bashrc" "$HOME/.bashrc"; then
  cp "$HOME/.bashrc" "$HOME/.bashrc.bak-$(date +%Y%m%d-%H%M%S)"
fi
cp "$POMME_PATH/default/bashrc" "$HOME/.bashrc"

# Configs (terminais, btop, starship) e web apps.
bash "$POMME_PATH/install/config.sh"
pomme-webapps-install

# Claude Code: pasta de trabalho e skills do pomme (Super+Shift+Ctrl+A ou o robô da barra).
mkdir -p "$HOME/Work"
pomme-agent-skills-link
