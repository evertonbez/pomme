#!/bin/bash
# Login: greetd no lugar do GDM. Depois da senha do disco, entra sozinho e
# abre a sessão já na tela de bloqueio (como o Omarchy). Chaveiro: gnome-keyring.
# Pode rodar de novo.
set -eEo pipefail

POMME_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

sudo dnf install -y greetd tuigreet
sed "s/__USER__/$USER/" "$POMME_PATH/etc/greetd/config.toml" | sudo tee /etc/greetd/config.toml >/dev/null
sudo chmod 644 /etc/greetd/config.toml
sudo install -m 755 "$POMME_PATH/bin/pomme-autologin-session" /usr/local/bin/pomme-autologin-session
sudo install -d -o greetd -g greetd -m 755 /var/cache/tuigreet
sudo systemctl disable gdm.service 2>/dev/null || true
sudo systemctl enable greetd.service
sudo systemctl set-default graphical.target

# Chaveiro: gnome-keyring com chaveiro padrão sem senha (o oo7 do Fedora
# precisaria da senha de login, que o login automático não tem).
if rpm -q oo7-daemon &>/dev/null; then
  sudo dnf swap -y oo7-daemon gnome-keyring --allowerasing
fi
rpm -q gnome-keyring &>/dev/null || sudo dnf install -y gnome-keyring
for pkg in pam_oo7 oo7-portal; do
  ! rpm -q "$pkg" &>/dev/null || sudo dnf remove -y "$pkg"
done
bash "$POMME_PATH/install/keyring.sh"
