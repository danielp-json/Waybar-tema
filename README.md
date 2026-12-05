#  Waybar-tema

Minha configuração da Waybar para Hyprland: caixinhas com linha colorida, workspaces em números persas (۱ ۲ ۳) e menu de energia.

![screenshot](screenshot.png)

## ✨ Recursos

- Relógio + clima (wttr.in)
- Workspaces em números persas
- Visualizador de áudio (cava)
- Música tocando (mpris / playerctl)
- Ícone do Spotify (verde tocando; clique abre, botão direito pausa, rolar troca a música)
- Título da janela ativa
- Volume, microfone, bluetooth, bateria, brilho e CPU
- Menu de energia: suspender, reiniciar e desligar (passe o mouse no ⏻)

## 📦 Dependências (Arch)

```bash
sudo pacman -S waybar cava playerctl curl pavucontrol blueman \
  ttf-jetbrains-mono-nerd noto-fonts
```

## 🚀 Instalação

```bash
git clone https://github.com/danielp-json/Waybar-tema ~/.config/waybar
chmod +x ~/.config/waybar/scripts/*.sh
pkill waybar; waybar &
```
