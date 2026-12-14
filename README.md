# pomme

Hyprland no Fedora com o desktop do [Omarchy 4](https://github.com/basecamp/omarchy): barra, menu, notificações, tela de bloqueio, temas e atalhos, mas instalado com `dnf` em vez de pacman.

O pomme parte de um Fedora comum (Workstation, com GNOME) e deixa a máquina com:

- **Hyprland** (COPR `lionheartp/Hyprland`) com a configuração em Lua do Omarchy 4.
- **Desktop em Quickshell**: barra, menu (Super+Espaço), central de notificações, OSD, tela de bloqueio, área de transferência e papel de parede.
- **24 temas** do Omarchy, com seletor (Super+Ctrl+T) e o [Aether](https://github.com/omacom/aether) para criar temas a partir de um papel de parede.
- **Plugins do marketplace do Omarchy** funcionando sem mudanças (System Monitor, Lock Clock e SSHDrops já vêm instalados).
- **Menu adaptado ao Fedora**: instalar e remover pacotes (dnf), Flatpaks (Flathub) e web apps; atualizar o sistema e o firmware; snapshots (snapper).
- **Zed** como editor padrão, com as configurações salvas no repositório e um tema que acompanha o tema do pomme.
- **Apps**: Chrome, Ghostty, Kitty, Alacritty, Docker, LocalSend, Pinta, Satty; Node e Claude Code pelo mise; terminal com starship, zoxide, eza, fzf e bat.
- **Login como no Omarchy**: depois da senha do disco, entra sozinho e abre na tela de bloqueio (greetd).

## Instalar

Num Fedora 44 ou mais novo, x86_64, logado como seu usuário (com sudo):

```bash
curl -fsSL https://raw.githubusercontent.com/evertonbez/pomme/main/boot.sh | bash
```

Ou, clonando à mão:

```bash
git clone https://github.com/evertonbez/pomme.git ~/.local/share/pomme
~/.local/share/pomme/install.sh
```

O pomme precisa ficar em `~/.local/share/pomme`. O instalador:

1. Tira um snapshot do sistema, se o snapper estiver configurado.
2. Instala o Hyprland, o desktop, os apps, os plugins, o Aether e os papéis de parede.
3. Troca o GDM pelo greetd e o chaveiro oo7 pelo gnome-keyring.
4. Pergunta se pode remover o GNOME (cerca de 300 pacotes). Se você estiver dentro do GNOME, ele não remove e mostra o comando para rodar depois num TTY.

Depois, reinicie. Se algo falhar, corrija e rode `./install.sh` de novo: cada etapa pula o que já está feito.

**Antes de instalar, ajuste:**

- **Teclado:** `br,us` (ABNT2 e americano) em `config/hypr/input.lua`.
- **Apps:** listas em `install/apps.packages` (dnf), `install/apps.flatpak` e `install/apps.mise`.
- **Web apps:** arquivos `.desktop` em `applications/`.

## Atualizar

```bash
cd ~/.local/share/pomme && git pull && ./install.sh
```

O Quickshell (do COPR) e a Qt ficam travados com `dnf versionlock`: uma Qt mais nova que a do Quickshell deixa o desktop sem barra nem bloqueio (tela preta). Quando o COPR `lionheartp/Hyprland` publicar um Quickshell para a Qt nova, libere com `sudo dnf versionlock clear` e atualize.

Suas configurações em `~/.config` que mudaram ganham uma cópia `.bak-<data>` antes de serem trocadas. A organização da barra (`~/.config/pomme/shell.json`) nunca é sobrescrita.

## Atalhos principais

| Atalho | O que faz |
|---|---|
| Super+Espaço | Menu do pomme |
| Super+Alt+Espaço | Apps |
| Super+K | Lista de todos os atalhos |
| Super+Enter | Terminal |
| Super+Shift+B | Navegador |
| Super+Shift+F | Arquivos |
| Super+W | Fechar janela |
| Super+F | Tela cheia |
| Super+T | Janela flutuante / lado a lado |
| Super+1…9 | Ir para a área de trabalho |
| Super+Ctrl+T | Trocar tema |
| Super+Ctrl+Espaço | Trocar papel de parede |
| Super+Ctrl+V | Histórico da área de transferência |
| Super+Ctrl+E | Emojis |
| Print | Captura de tela |
| Super+Ctrl+L | Bloquear |
| Super+Esc | Menu de sistema (sair, reiniciar, desligar) |

No terminal: **Ctrl+R** busca no histórico de comandos, **Ctrl+T** busca arquivos e **Alt+C** entra numa pasta.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `install.sh`, `boot.sh` | Instalador e instalação em um comando |
| `install/` | Etapas da instalação e listas de pacotes |
| `bin/` | Comandos `pomme-*` (o menu e os atalhos chamam estes) |
| `shell/` | Desktop em Quickshell (QML) |
| `default/` | Configuração base: Hyprland em Lua, menu, bash, fontes |
| `config/` | O que vai para `~/.config` (o que você personaliza) |
| `themes/` | Temas |
| `applications/` | Atalhos de web apps e ícones |
| `etc/` | Arquivos de sistema (greetd, PAM, teclado) |
| `docs/historico.md` | Como foi a migração do Omarchy para o Fedora |

## Compatibilidade com o Omarchy

Os plugins e apps feitos para o Omarchy 4 chamam comandos `omarchy-*` e usam `~/.config/omarchy`. O `bin/pomme-compat-setup` cria esses nomes em `compat/bin` (apontando para os `pomme-*`) e liga as pastas de plugins, temas e papéis de parede às do pomme. Por isso o pomme se identifica como Omarchy 4.6.1 (`pomme-version`).

## Créditos

- [Omarchy](https://github.com/basecamp/omarchy), de David Heinemeier Hansson: o desktop, os temas, os atalhos e a maior parte dos comandos.
- [Omadora](https://github.com/elpritchos/omadora): referência para empacotar no Fedora.
- Plugins: [System Monitor](https://github.com/Harshith292002/omarchy-system-monitor), [Lock Clock](https://github.com/Braudel-S/omarchy-lock-clock), [SSHDrops](https://github.com/FlyingBassHot/omarchy-sshdrops).

Licença MIT (veja `LICENSE`).
