# Hyprland Dotfiles — Catppuccin Mocha 💜

کانفیگ بنفش و تیرهٔ Hyprland با تم **Catppuccin Mocha**: لبه‌های گرادیان بنفش‌ـ‌صورتی، بلور، گوشه‌های گرد، انیمیشن‌های نرم و پشتیبانی از صفحه‌کلید فارسی.

A purple-and-dark Hyprland rice using the Catppuccin Mocha palette, with English + Persian keyboard layouts.

![پیش‌نمایش](assets/preview.jpg)

> این تصویر یک نمای طراحی‌شده (ماکاپ) با رنگ‌ها و چیدمان همین کانفیگ است، نه اسکرین‌شات واقعی؛ آیکون‌های نوار در نسخهٔ واقعی از Nerd Font هستند.

## شامل چه چیزهایی است

| برنامه | کار |
|---|---|
| `hypr/hyprland.conf` | مدیر پنجره، میان‌برها، انیمیشن‌ها |
| `hypr/hyprlock.conf` | صفحهٔ قفل با ساعت بزرگ و پس‌زمینهٔ تار |
| `hypr/hypridle.conf` | قفل بعد از ۵ دقیقه، خاموشی صفحه ۷ دقیقه، خواب ۲۰ دقیقه |
| `hypr/hyprpaper.conf` | والپیپر |
| `waybar/` | نوار بالای شناور با زبان صفحه‌کلید، صدا، شبکه، CPU، رم و باتری |
| `wofi/` | لانچر برنامه‌ها |
| `kitty/` | ترمینال نیمه‌شفاف |
| `mako/` | اعلان‌ها |

## نصب

```bash
git clone https://github.com/Arian-Rostaei/hyperland-dotfiles.git
cd hyperland-dotfiles
./install.sh
```

اسکریپت از کانفیگ‌های فعلی شما در `~/.config-backup-<تاریخ>` پشتیبان می‌گیرد و بعد لینک می‌سازد. روی Arch می‌تواند بسته‌ها را هم نصب کند.

**فونت‌ها:** JetBrainsMono Nerd Font و Vazirmatn (برای متن فارسی).

## میان‌برها

| کلید | کار |
|---|---|
| `Super + Enter` | ترمینال |
| `Super + D` | لانچر |
| `Super + Q` | بستن پنجره |
| `Super + E` | فایل‌منیجر |
| `Super + F` | تمام‌صفحه |
| `Super + V` | شناور کردن پنجره |
| `Super + L` | قفل صفحه |
| `Super + 1…0` | رفتن به فضای کاری |
| `Super + Shift + 1…0` | بردن پنجره به فضای کاری |
| `Super + S` | فضای کاری مخفی |
| `Super + Shift + V` | تاریخچهٔ کلیپ‌بورد |
| `Print` | اسکرین‌شات از ناحیه (کپی) |
| `Super + Print` | اسکرین‌شات کل صفحه در `~/Pictures` |
| `Alt + Shift` | تغییر زبان انگلیسی ⇄ فارسی |
| `Super + Shift + E` | خروج از Hyprland |

## شخصی‌سازی

- رنگ‌ها: `hypr/mocha.conf`
- نمایشگر: خط `monitor` در `hyprland.conf` (مثلاً `monitor = eDP-1, 1920x1080@60, 0x0, 1`)
- والپیپر: فایل خودتان را در `hypr/wallpapers/` بگذارید و مسیر را در `hyprpaper.conf` عوض کنید.

## اعتبار

پالت رنگ از [Catppuccin](https://github.com/catppuccin/catppuccin) (MIT).
