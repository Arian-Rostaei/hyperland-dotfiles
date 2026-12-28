#!/usr/bin/env bash
# نصب کانفیگ‌های Hyprland (Catppuccin Mocha)
# از کانفیگ‌های قبلی پشتیبان می‌گیرد و سپس لینک می‌سازد.
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP="$HOME/.config-backup-$(date +%F_%H-%M-%S)"
PKGS=(hyprland hyprpaper hyprlock hypridle waybar wofi kitty mako thunar
      grim slurp wl-clipboard cliphist brightnessctl playerctl pavucontrol
      network-manager-applet polkit-gnome ttf-jetbrains-mono-nerd vazirmatn-fonts)

if command -v pacman >/dev/null 2>&1; then
    read -rp "بسته‌ها با pacman نصب شوند؟ [y/N] " ans
    if [[ "${ans,,}" == "y" ]]; then
        sudo pacman -S --needed "${PKGS[@]}" || echo "بعضی بسته‌ها (مثل vazirmatn-fonts) ممکن است در AUR باشند."
    fi
else
    echo "توزیع شما Arch نیست؛ این بسته‌ها را دستی نصب کنید: ${PKGS[*]}"
fi

for app in hypr waybar wofi kitty mako; do
    if [[ -e "$CFG/$app" && ! -L "$CFG/$app" ]]; then
        mkdir -p "$BACKUP"
        mv "$CFG/$app" "$BACKUP/"
        echo "پشتیبان: $CFG/$app → $BACKUP/$app"
    fi
    rm -f "$CFG/$app"
    ln -s "$DIR/$app" "$CFG/$app"
    echo "لینک شد: $app"
done

echo "تمام شد ✨  از Hyprland خارج و دوباره وارد شوید (Super+Shift+E)."
