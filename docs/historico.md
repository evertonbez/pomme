# Histórico: Fedora GNOME → Fedora + Hyprland (base Omarchy 4)

Diário da migração que deu origem ao pomme. As referências `omarchy-quattro/` e `omadora-master/` eram cópias locais do Omarchy 4 e do Omadora, fora deste repositório.

## Estado (11/12/2026)

- **Fase 0 feita:** snapper instalado, snapshot nº 1 de `/` e de `/home` ("fase0"). Para ver: `sudo snapper -c root list`.
- **Fase 1 feita:** COPR `lionheartp/Hyprland` habilitado e pacotes de `install/hyprland.packages` instalados. O GNOME continua intacto.
- **Fase 2 feita, falta testar na tela:** a config Lua do Omarchy 4 está em `default/hypr/` e `config/hypr/`, enxuta, com as binds originais. O `Hyprland --verify-config` passa. Teclado `br,us` (ABNT2).
- **Provisórios até a Fase 3:** Super+Espaço abre o Fuzzel (lançador), Super+Esc abre o menu de sistema, Super+K lista os atalhos, a barra é o Waybar e as notificações são do Mako. Os painéis de áudio, rede, Bluetooth e energia abrem as configurações do GNOME.
- **Fase 3 feita:** desktop Quickshell do Omarchy 4 rodando (barra, menu, notificações, OSD, bloqueio, polkit, clipboard). Desligados em `~/.config/pomme/shell.json`: dock, agentes, voz, lembretes, clima, Tailscale, digital, câmera, Dropbox. Escala da tela 1.
- **Fase 4 feita:** troca de tema e seletor (Super+Ctrl+T) funcionam (testado Tokyo Night, Catppuccin Latte, Gruvbox). Papéis de parede baixados com `pomme-theme-bg-download` (18 temas; 6 temas novos do Omarchy 4 ainda sem imagens publicadas). Barra opaca para dar contraste.
- **Fase 5 feita (testada):** `install/apps.sh` instala terminal (starship, zoxide, eza, fzf, fd, bat, tldr, fastfetch, btop, ghostty, kitty, alacritty), Docker, Chrome, gravação de tela, ffmpeg (RPM Fusion), impressão, LocalSend e Pinta (Flatpak), e pelo mise Node, Claude Code, Playwright CLI e Satty. Bash no estilo Omarchy e 23 web apps/atalhos.
- **Fase 6 feita:** `install/login.sh e install/remove-gnome.sh` troca o GDM pelo greetd + tuigreet (abre o Hyprland pelo uwsm; o chaveiro oo7 desbloqueia no login) e remove 300 pacotes do GNOME e os provisórios (`install/remove-gnome.packages`), protegendo o que o pomme usa (`install/keep.packages`). Snapshots snapper: 2 "antes-fase6" e 3 "fase6-final". Reiniciado e conferido: nenhum serviço com falha.
- **Boot igual ao Omarchy:** depois da senha do disco, o greetd faz login automático (`pomme-autologin-session`) e a sessão abre na tela de bloqueio (`pomme-lock-on-start`). Chaveiro: gnome-keyring com chaveiro padrão sem senha (`install/keyring.sh`), como no Omarchy; o oo7 do Fedora saiu.
- **Plugins da comunidade (marketplace do Omarchy 4):** `pomme plugin add <git> --enable` (comandos portados do Omarchy). Compatibilidade sem alterar os plugins: `pomme-compat-setup` cria nomes `omarchy-*` em `compat/bin` (no PATH) e liga `~/.config/omarchy/plugins` a `~/.config/pomme/plugins`. Instalados (lista em `install/plugins.list`): System Monitor, Lock Clock e SSHDrops. O shell lê o bloco `omarchy` do manifest como `pomme` (ids `omarchy.*` → `pomme.*`); a tela de bloqueio clonada usa `/etc/pam.d/omarchy-lock-password` → `pomme-lock-password`. Trocar a tela de bloqueio com a sessão bloqueada derruba o bloqueio (recuperar com `hyprctl eval 'hl.clear_crashed_lockscreen()'`). O `shell.json` agora só é copiado se não existir. Ao sincronizar com rsync, excluir `compat/`.
- **Menu revisado (12/12/2026):** saíram ~300 itens do Arch e de recursos não usados (Install/Remove do Omarchy, canal, kernel, Tiny, Windows VM, voz, ditado, lembretes, região China, Secure Boot, SSH no TPM, protetor de tela). Novos para o Fedora: Install/Remove → Package (dnf + fzf), Flatpak (Flathub), Web App; Update → System (dnf, flatpak, mise) e Firmware (fwupd); System → Snapshots (snapper). Setup → Defaults lista só o que está instalado. Backup do menu antigo: commit futuro / omarchy-quattro.
- **Aether (gerador de temas, omacom/aether):** `install/aether.sh` baixa o binário oficial para `~/.local/bin`. Ele exige `omarchy version` ≥ 4.5: `pomme-version` informa a base Omarchy 4.6.1; `~/.config/omarchy/{themes,backgrounds}` apontam para os do pomme. Terminal: Ctrl+R/Ctrl+T/Alt+C do fzf corrigidos para o caminho do Fedora.
- O projeto se chama **pomme**. No notebook fica em `~/.local/share/pomme` (`POMME_PATH`) e os comandos são `pomme-*`.

## A ideia

- **O que fica do Omarchy 4 (`omarchy-quattro/`):** o jeito de usar. Atalhos, configuração do Hyprland em Lua, o desktop em Quickshell (barra, menu, notificações, OSD, bloqueio, clipboard, papel de parede), temas e os scripts `omarchy-*` que de fato são usados.
- **O que vem do Omadora (`omadora-master/`):** o jeito de instalar no Fedora. Listas de pacotes `dnf`, COPRs, instalador em etapas (`install.sh` → preflight / packaging / config / login / post-install), ajuste de SELinux para o gnome-keyring e os equivalentes Fedora dos scripts.
- **O que sai:** tudo que é Arch (pacman, yay/AUR, limine, mkinitcpio, ISO, provisionamento, OEM, aarch64) e tudo que é gosto pessoal do DHH (apps próprios dele, coleta de uso de agentes de IA, ajustes de hardware de outras marcas, migrations antigas).

## O que eu vi nos dois projetos

| | Omarchy 4 (4.0.0 alpha) | Omadora |
|---|---|---|
| Tamanho | ~6.100 arquivos reais (713 comandos em `bin/`) | ~570 arquivos reais |
| Base | Arch + repositório próprio `omarchy-pkgs` | Fedora 44 mínimo + COPR |
| Desktop | Quickshell próprio (`shell/`, plugins) | Waybar + Wofi + Mako |
| Config Hyprland | Lua (`default/hypr/*.lua`) | Lua também (mesmo padrão) |
| Login | greetd | sem tela de login gráfica (`omadora` no TTY) |
| Rede | NetworkManager | remove NetworkManager, usa iwd |
| Snapshots | snapper + limine | não tem |

Os arquivos `*:Zone.Identifier` (~6.150) são lixo do download pelo Windows e podem ser apagados.

## O que já confirmei no notebook (Fedora 45)

- COPR `lionheartp/Hyprland` (o mesmo que o Omadora usa) tem build para F45: **Hyprland 0.57.2**, hyprlock 0.9.8, hypridle 0.1.8, hyprpaper, hyprsunset, uwsm 0.27.2, xdg-desktop-portal-hyprland 1.5.0.
- No repositório oficial do Fedora: **quickshell**, greetd, kitty, mako e waybar.
- GPU Intel, disco btrfs com LUKS. Isso permite snapshot antes de cada fase.

## Diferenças em relação ao Omadora

1. **Instalar por cima do Fedora que já existe**, não numa instalação mínima nova. O GNOME fica de reserva até o fim.
2. **Manter o NetworkManager.** O Omarchy 4 também usa e é o que já funciona no notebook.
3. **Usar o desktop Quickshell do Omarchy 4**, não Waybar/Wofi.
4. **Ter snapshots** (snapper em btrfs), que o Omadora não tem.

## Fases

### Fase 0: preparação
- Snapshot btrfs do sistema atual (snapper) e um ponto de retorno documentado.
- Criar o repositório do projeto aqui em `rice-fedora/` (git), com a estrutura parecida com a do Omadora.
- Apagar os `Zone.Identifier` das referências.

### Fase 1: Hyprland ao lado do GNOME
- Habilitar o COPR `lionheartp/Hyprland` e instalar hyprland, uwsm, hyprlock, hypridle, portal, quickshell, terminal e fontes.
- Conferir que a sessão Hyprland (via uwsm) aparece no GDM e abre.

### Fase 2: configuração do Hyprland
- Trazer `default/hypr/` e `config/hypr/` do Omarchy 4, enxugando: tirar nvidia, ditado/voz, `tiny`, wide-gamut, perfis de hardware de outras marcas e os apps do DHH.
- Atalhos e janelas iguais aos do Omarchy.

### Fase 3: desktop Quickshell (a parte maior)
- Trazer `shell/` com um conjunto escolhido de plugins: bar, menu, notifications, osd, lock, polkit, clipboard, background, panels.
- O shell chama ~175 comandos `omarchy-*`. Portar só os necessários e trocar `pacman`/`yay` por `dnf`/`flatpak` (139 comandos mexem com pacotes).

### Fase 4: temas e aparência
- Trazer `themes/` e o sistema de troca de tema (GTK, Qt/Kvantum, terminal, Hyprland e shell juntos).

### Fase 5: apps e ferramentas
- Terminal, shell (bash/starship/zoxide/eza/fzf), Neovim, mise, ferramentas de dev, navegador e Flatpaks.
- Cada app do Omarchy entra só se você quiser (lista para escolher).

### Fase 6: tirar o GNOME
- Remover os pacotes `gnome-*` desnecessários (lista já feita na outra sessão).
- Trocar GDM por greetd, como no Omarchy 4.
- Snapshot final.

## Decisões em aberto

1. ~~Nome e prefixo dos comandos.~~ Decidido: **pomme**.
2. **Quais recursos do Omarchy 4 entram:** agentes de IA, web apps, ditado por voz, lembretes, dock, captura de tela/gravação, extração de texto (OCR), jogos, VM Windows.
3. **Terminal padrão:** o Omarchy 4 traz Foot, Kitty, Ghostty e Alacritty.
4. **Atualizações:** como o projeto se atualiza depois de instalado (git pull + script, como no Omadora, ou pacote RPM próprio).
