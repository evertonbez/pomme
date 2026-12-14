#!/bin/bash
# Instalador do pomme: Hyprland + desktop do Omarchy 4 num Fedora.
# Rode a partir de ~/.local/share/pomme (o boot.sh já clona lá).
# Pode rodar de novo para aplicar atualizações: cada etapa pula o que já está feito.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export POMME_PATH PATH="$POMME_PATH/bin:$PATH"

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
fail() { printf '\033[1;31mErro: %s\033[0m\n' "$*" >&2; exit 1; }
trap 'fail "a etapa falhou (linha $LINENO). Corrija e rode ./install.sh de novo."' ERR

# Verificações.
[[ $EUID -ne 0 ]] || fail "rode como seu usuário, não como root (o script usa sudo)."
. /etc/os-release
[[ $ID == fedora ]] || fail "o pomme é para Fedora (este sistema é $PRETTY_NAME)."
((VERSION_ID >= 44)) || fail "precisa do Fedora 44 ou mais novo."
[[ $(uname -m) == x86_64 ]] || echo "Aviso: só foi testado em x86_64."
[[ $POMME_PATH == "$HOME/.local/share/pomme" ]] ||
  fail "o pomme precisa estar em ~/.local/share/pomme (está em $POMME_PATH)."
sudo -v || fail "precisa de sudo."

# Snapshot de segurança, se o snapper já estiver configurado.
if command -v snapper &>/dev/null && sudo snapper -c root list &>/dev/null; then
  step "Snapshot antes do pomme"
  sudo snapper -c root create -d "antes do pomme" || true
fi

step "Hyprland";               bash "$POMME_PATH/install/hyprland.sh"
step "Desktop (Quickshell)";   bash "$POMME_PATH/install/shell.sh"
step "Apps e ferramentas";     bash "$POMME_PATH/install/apps.sh"
step "Zed (editor)";           bash "$POMME_PATH/install/zed.sh"
step "Plugins da comunidade";  bash "$POMME_PATH/install/plugins.sh"
step "Aether (gerador de temas)"; bash "$POMME_PATH/install/aether.sh"
step "Papéis de parede dos temas"
pomme-theme-bg-download $(ls "$POMME_PATH/themes") || echo "Alguns papéis de parede não baixaram; rode pomme-theme-bg-download depois."
step "Login (greetd) e chaveiro"; bash "$POMME_PATH/install/login.sh"

# GNOME: remover encerra a sessão GNOME, então só fora dela.
if rpm -q --quiet gnome-shell; then
  step "GNOME"
  if [[ ${XDG_CURRENT_DESKTOP:-} == *GNOME* ]]; then
    echo "O GNOME continua instalado. Para removê-lo, saia dele e rode num TTY (Ctrl+Alt+F3):"
    echo "  ~/.local/share/pomme/install/remove-gnome.sh"
  else
    read -rp "Remover o GNOME (cerca de 300 pacotes)? [s/N] " answer
    [[ $answer == [sS]* ]] && bash "$POMME_PATH/install/remove-gnome.sh"
  fi
fi

step "Pronto"
echo "Reinicie o computador para entrar no pomme: sudo reboot"
