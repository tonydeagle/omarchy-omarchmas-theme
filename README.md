# Omarchmas

> *Cabin in the Woods meets Traditional Western Christmas* — a complete, drop-in custom theme and festive desktop experience for **Omarchy 4.5 (Hyprland + Quickshell)**.

![Omarchmas Preview](preview.png)

## Aesthetic & Palette

Built around deep spruce-tinted charcoal timber surfaces, candlelit snow typography, warm **Hearth Amber Gold** accents, **Warm Balsam Pine** evergreens, and **Spiced Holly** highlights — high-contrast and comfortable for long sessions.

| Role | Name | Hex |
| :--- | :--- | :--- |
| Background | Deep Spruce Charcoal | `#1a231f` |
| Dark Surface | Hearth Timber | `#151c18` |
| Elevated Surface | Warm Pine Paneling | `#243029` |
| Selection | Evergreen Velvet | `#303e35` |
| Foreground | Candlelit Snow | `#f5ede0` |
| Primary Accent | Hearth Amber Gold | `#e5a147` |
| Secondary / Pine | Warm Balsam Pine | `#6fa166` |
| Urgent / Alert | Spiced Holly | `#db5c4a` |
| Warmth / Ember | Glowing Ember | `#e07b3c` |
| Winter Mist | Frosted Spruce | `#7cb0a3` |
| Night Sky | Twilight Window | `#7a9bb5` |
| Festive Depth | Mulled Wine | `#c4767d` |

- **Active Window Border:** Hearth Amber Gold → Warm Balsam Pine (`45deg`) with a gentle 10-second firelight shimmer loop
- **Window Effects:** Gentle rounding (`6px`), subtle amber active glow shadow, and frosted hearth blur across translucent Omarchy Shell surfaces
- **Icons:** `Yaru-sage`
- **Recommended Font:** `JetBrainsMono Nerd Font`

## Included Components

### Core Theme Files
- `colors.toml` — Master palette (auto-renders Alacritty, Foot, Ghostty, Kitty, Neovim, Helix, VS Code, Chromium, Obsidian, fcitx5, keyboard RGB, and CLI themes)
- `hyprland.lua` — Border gradient, slow firelight shimmer, gentle rounding, hearth shadow, frosted blur & layer rules
- `shell.*.toml` — Frosted dark-spruce overrides for `bar`, `launcher`, `lock`, `menu`, `notifications`, `popups`, and `polkit`
- `btop.theme` — Hand-tuned festive system monitor theme
- `icons.theme` — `Yaru-sage`
- `preview.png` — Theme switcher hero thumbnail (`2560×1440`)
- `backgrounds/` — Curated winter cabin & festive photography plus a seamless **4K UHD (`3840×2160`)** looping fireplace & falling-snow video wallpaper (`omarchmas-living-hearth.mp4`)

### Festive Extras (`extras/`)
- **Native Quickshell Plugin (`tonydeagle.omarchmas`):**
  - Minimal `❄` Christmas countdown pill on the bar (automatically visible only when `omarchmas` is active)
  - Left-click popup with live countdown, December progress bar, snowfall mode toggles (**Behind**, **Overlay**, **Off**), *Next Scene*, and *Warmth* controls
  - Right-click quick-cycles click-through snowfall (`omarchy-shell tonydeagle.omarchmas cycleSnow`)
- **Reversible `theme-set` Hook (`extras/hook/omarchmas-theme-hook.sh`):**
  - Automatically activates the custom **OMARCHMAS** animated screensaver (`screensaver.txt`), evergreen pine Fastfetch logo (`about.txt`), festive Starship prompt (`omarchmas-starship.toml`), and cozy `4800K` candlelight screen warmth (`hyprsunset`) when switching to `omarchmas`
  - Cleanly backs up and restores your original configs and display temperature whenever you switch to any other theme

## Installation

### Quick Install (Core Theme)

Install directly through Omarchy's built-in theme installer:

```bash
omarchy theme install https://github.com/tonydeagle/omarchy-omarchmas-theme
```

This installs the full `colors.toml` palette (18+ themed apps), all 7 frosted `shell.*.toml` overlays, `btop.theme`, `Yaru-sage` icons, `preview.png`, and all 10 backgrounds (including the 4K looping `omarchmas-living-hearth.mp4` video wallpaper).

### Full Omarchmas Experience (Optional Extras)

Because `omarchy theme install` restricts custom `.lua` files from cloned repos for safety, you can run the included installer script to unlock the full **Omarchmas** suite (Hyprland firelight border shimmer, gentle rounding & frosted hearth blur, click-through snowfall & Christmas countdown bar widget, OMARCHMAS screensaver, Fastfetch pine emblem, festive Starship prompt, and reversible `4800K` candlelight warmth hook):

```bash
~/.config/omarchy/themes/omarchmas/extras/install-omarchmas.sh
omarchy theme set omarchmas
omarchy font set "JetBrainsMono Nerd Font"
```

> Want to preview everything in your browser first? Open [`omarchmas-showcase.html`](omarchmas-showcase.html) locally!

### Handy Commands
- Cycle wallpapers: `omarchy theme bg next` (or `Super+Ctrl+Space`)
- Cycle snowfall mode: `omarchy-shell tonydeagle.omarchmas cycleSnow`
- Preview screensaver: `omarchy-launch-screensaver force`
- Check Fastfetch emblem: `fastfetch`
