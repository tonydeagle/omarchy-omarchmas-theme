#!/bin/bash
# Install Omarchmas theme + all festive Omarchy 4.5 extras
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
THEME_DST="$HOME/.config/omarchy/themes/omarchmas"
PLUGIN_DST="$HOME/.config/omarchy/plugins/tonydeagle.omarchmas"
ASSETS_DST="$HOME/.config/omarchy/omarchmas"

if [[ "$(realpath -m "$SRC_DIR")" != "$(realpath -m "$THEME_DST")" ]]; then
  echo "1/5 Copying Omarchmas theme files to $THEME_DST ..."
  mkdir -p "$THEME_DST/backgrounds"
  cp "$SRC_DIR/colors.toml" \
     "$SRC_DIR/icons.theme" \
     "$SRC_DIR/hyprland.lua" \
     "$SRC_DIR/btop.theme" \
     "$SRC_DIR/preview.png" \
     "$SRC_DIR/shell.bar.toml" \
     "$SRC_DIR/shell.launcher.toml" \
     "$SRC_DIR/shell.lock.toml" \
     "$SRC_DIR/shell.menu.toml" \
     "$SRC_DIR/shell.notifications.toml" \
     "$SRC_DIR/shell.polkit.toml" \
     "$SRC_DIR/shell.popups.toml" \
     "$THEME_DST/"
  rm -f "$THEME_DST/backgrounds/omarchmas-cabin-hearth.jpg"
  cp -u "$SRC_DIR/backgrounds/"* "$THEME_DST/backgrounds/"
else
  echo "1/5 Theme files already in $THEME_DST (skipping self-copy) ..."
fi

echo "2/5 Installing Omarchmas shell plugin (snowfall + countdown) to $PLUGIN_DST ..."
mkdir -p "$PLUGIN_DST"
cp "$SRC_DIR/extras/plugin/manifest.json" \
   "$SRC_DIR/extras/plugin/Service.qml" \
   "$SRC_DIR/extras/plugin/BarWidget.qml" \
   "$PLUGIN_DST/"

echo "3/5 Installing festive branding & Starship assets to $ASSETS_DST ..."
mkdir -p "$ASSETS_DST"
cp "$SRC_DIR/extras/branding/screensaver.txt" \
   "$SRC_DIR/extras/branding/about.txt" \
   "$SRC_DIR/extras/starship/omarchmas-starship.toml" \
   "$ASSETS_DST/"

echo "4/5 Installing reversible theme-set hook ..."
omarchy hook install theme-set "$SRC_DIR/extras/hook/omarchmas-theme-hook.sh"

echo "5/5 Registering Omarchmas bar widget & rescanning shell plugins ..."
omarchy-shell shell rescanPlugins >/dev/null 2>&1 || true
omarchy bar put tonydeagle.omarchmas --section centerEnd --index 0

echo "Done! Apply with: omarchy theme set omarchmas"
