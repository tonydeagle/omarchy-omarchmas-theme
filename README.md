<div align="center">

# ❄ Omarchmas

### *Cabin in the Woods meets Traditional Western Christmas for Omarchy 4.5*

[![Live Showcase](https://img.shields.io/badge/❄_Live_Interactive_Showcase-e5a147?style=for-the-badge&logoColor=101512)](https://tonydeagle.github.io/omarchy-omarchmas-theme/)
[![Omarchy 4.5](https://img.shields.io/badge/Omarchy-4.5+-6fa166?style=for-the-badge&labelColor=1a231f)](https://omarchy.org/themes/)
[![Hyprland](https://img.shields.io/badge/Hyprland_+_Quickshell-db5c4a?style=for-the-badge&labelColor=1a231f)](https://hyprland.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-7cb0a3?style=for-the-badge&labelColor=1a231f)](LICENSE)

<br/>

[![Omarchmas Preview](preview.png)](https://tonydeagle.github.io/omarchy-omarchmas-theme/)

*Click the preview above to open the **[interactive showcase](https://tonydeagle.github.io/omarchy-omarchmas-theme/)** with live snowfall, 4K fireplace video, palette swatches, and desktop mockups.*

</div>

---

## 🎄 Quick Install

Install **Omarchmas** directly with Omarchy's built-in theme manager:

```bash
omarchy theme install https://github.com/tonydeagle/omarchy-omarchmas-theme
```

> [!TIP]
> **Recommended Font:** `omarchy font set "JetBrainsMono Nerd Font"` for crisp bar & terminal glyphs.

---

## 🔥 Full Festive Experience *(Optional Extras)*

`omarchy theme install` applies the complete core theme (`colors.toml` across 18+ apps, all 7 frosted shell overlays, `btop.theme`, `Yaru-sage` icons, `preview.png`, and all 10 backgrounds including the 4K living-hearth video).

To also unlock the **Omarchmas festive extras** — click-through desktop snowfall, the `❄` Christmas countdown bar pill & popup, animated **OMARCHMAS** screensaver, Fastfetch evergreen emblem, festive Starship prompt, Hyprland firelight border shimmer, and reversible `4800K` candlelight warmth — run:

```bash
~/.config/omarchy/themes/omarchmas/extras/install-omarchmas.sh
omarchy theme set omarchmas
```

> [!NOTE]
> **100% Auto-Reversible:** Switching away to any other Omarchy theme automatically hides the snowfall & countdown widget and restores your original Starship prompt, screensaver, Fastfetch logo, and display temperature.

---

## 🎨 Color Palette

Warm firelight tones over deep spruce-tinted charcoal (`~14:1` text contrast for comfortable long sessions):

| Swatch | Name | Hex | Role |
| :---: | :--- | :--- | :--- |
| ![#101512](https://placehold.co/16x16/101512/101512.png) | **Midnight Spruce** | `#101512` | Deepest shadows & scrims |
| ![#1a231f](https://placehold.co/16x16/1a231f/1a231f.png) | **Deep Spruce Charcoal** | `#1a231f` | Primary UI, bar & terminal background |
| ![#303e35](https://placehold.co/16x16/303e35/303e35.png) | **Evergreen Velvet** | `#303e35` | Selection & active rows |
| ![#f5ede0](https://placehold.co/16x16/f5ede0/f5ede0.png) | **Candlelit Snow** | `#f5ede0` | Primary foreground text |
| ![#e5a147](https://placehold.co/16x16/e5a147/e5a147.png) | **Hearth Amber Gold** | `#e5a147` | Primary accent, highlights & keyboard RGB |
| ![#6fa166](https://placehold.co/16x16/6fa166/6fa166.png) | **Warm Balsam Pine** | `#6fa166` | Secondary evergreen & border gradient end |
| ![#db5c4a](https://placehold.co/16x16/db5c4a/db5c4a.png) | **Spiced Holly** | `#db5c4a` | Alerts, errors & active bar indicators |
| ![#e07b3c](https://placehold.co/16x16/e07b3c/e07b3c.png) | **Glowing Ember** | `#e07b3c` | Warm firelight highlights & btop gauges |
| ![#7cb0a3](https://placehold.co/16x16/7cb0a3/7cb0a3.png) | **Frosted Spruce** | `#7cb0a3` | Subtle winter frost accent |
| ![#7a9bb5](https://placehold.co/16x16/7a9bb5/7a9bb5.png) | **Twilight Window** | `#7a9bb5` | Winter night sky accent |
| ![#c4767d](https://placehold.co/16x16/c4767d/c4767d.png) | **Mulled Wine** | `#c4767d` | Festive berry depth |

---

## ✨ What's Included

| Component | Details |
| :--- | :--- |
| **Core Palette (`colors.toml`)** | Auto-renders Alacritty, Foot, Ghostty, Kitty, Neovim, Helix, VS Code, Chromium, Obsidian, fcitx5, keyboard RGB, and CLI themes |
| **Omarchy Shell (`shell.*.toml`)** | Matching frosted dark-spruce translucency (`0.82–0.92α`) and Gold → Balsam Pine borders across the bar, launcher, lock screen, menus, notifications, popups, and polkit |
| **Hyprland (`hyprland.lua`)** | Gold → Balsam Pine active border with slow 10s firelight shimmer, gentle `6px` rounding, subtle amber active glow shadow, and frosted shell blur |
| **Wallpapers (`backgrounds/`)** | 10 winter cabin & Christmas scenes including a seamless **4K UHD (`3840×2160`)** looping fireplace & window snowfall video (`omarchmas-living-hearth.mp4`) |
| **System Monitor (`btop.theme`)** | Hand-tuned Gold / Pine / Holly / Ember boxes and hearth-toned meters |
| **Shell Plugin (`tonydeagle.omarchmas`)** | Native Quickshell bar countdown (`❄ 22d`), popup card, and click-through snowfall (**Behind Windows**, **Overlay**, or **Off**) |
| **Terminal & Screensaver Hook** | Auto-swaps custom **OMARCHMAS** `ttfx` screensaver, evergreen Fastfetch logo, festive `❄ ❯` Starship prompt, and `4800K` candlelight warmth |
| **Icons (`icons.theme`)** | `Yaru-sage` |

---

## ⌨️ Handy Commands

| Action | Command |
| :--- | :--- |
| Apply theme | `omarchy theme set omarchmas` |
| Cycle wallpapers | `omarchy theme bg next` *(or `Super+Ctrl+Space`)* |
| Cycle snowfall mode | `omarchy-shell tonydeagle.omarchmas cycleSnow` *(or right-click `❄` pill)* |
| Preview screensaver | `omarchy-launch-screensaver force` |
| View Fastfetch emblem | `fastfetch` |

---

<div align="center">
  <sub>Warm hearth &amp; winter peace ❄ · Built for <a href="https://omarchy.org">Omarchy</a></sub>
</div>
