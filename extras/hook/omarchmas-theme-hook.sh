#!/bin/bash
# Omarchmas theme-set hook
# Automatically enables festive screensaver, Fastfetch pine logo, Starship prompt,
# and gentle candlelight screen warmth when switching to 'omarchmas', and restores
# your original configs cleanly when switching to any other theme.

set -euo pipefail

THEME_NAME="${1:-}"
ASSETS_DIR="$HOME/.config/omarchy/omarchmas"
STATE_DIR="$HOME/.local/state/omarchy"
BACKUP_DIR="$STATE_DIR/omarchmas-backups"
ACTIVE_MARKER="$STATE_DIR/omarchmas-active"

STARSHIP_DST="$HOME/.config/starship.toml"
BRANDING_DIR="$HOME/.config/omarchy/branding"
SCREENSAVER_DST="$BRANDING_DIR/screensaver.txt"
ABOUT_DST="$BRANDING_DIR/about.txt"

CANDLELIGHT_TEMP=4800

backup_file() {
  local src="$1"
  local name="$2"
  mkdir -p "$BACKUP_DIR"
  if [[ -f $src ]]; then
    cp -a "$src" "$BACKUP_DIR/${name}.orig"
    rm -f "$BACKUP_DIR/${name}.absent"
  else
    rm -f "$BACKUP_DIR/${name}.orig"
    : >"$BACKUP_DIR/${name}.absent"
  fi
}

restore_file() {
  local dst="$1"
  local name="$2"
  if [[ -f $BACKUP_DIR/${name}.orig ]]; then
    mkdir -p "$(dirname "$dst")"
    cp -a "$BACKUP_DIR/${name}.orig" "$dst"
  elif [[ -f $BACKUP_DIR/${name}.absent ]]; then
    rm -f "$dst"
  fi
}

current_sunset_temp() {
  local out
  out=$(hyprctl hyprsunset temperature 2>/dev/null) || return 1
  grep -oE '[0-9]+' <<<"$out" | head -n1
}

apply_candlelight_warmth() {
  command -v hyprctl >/dev/null 2>&1 || return 0
  command -v hyprsunset >/dev/null 2>&1 || return 0

  local cur=""
  cur=$(current_sunset_temp || true)
  if [[ -n $cur && $cur -lt 6000 ]]; then
    # User already has nightlight active; remember it and leave warmer temps alone
    printf '%s\n' "$cur" >"$BACKUP_DIR/nightlight-prev"
    return 0
  fi

  printf 'off\n' >"$BACKUP_DIR/nightlight-prev"

  if ! pgrep -x hyprsunset >/dev/null 2>&1; then
    setsid uwsm-app -- hyprsunset >/dev/null 2>&1 &
    sleep 0.5
  fi

  for _ in {1..6}; do
    hyprctl hyprsunset temperature "$CANDLELIGHT_TEMP" >/dev/null 2>&1 || true
    cur=$(current_sunset_temp || true)
    [[ $cur == "$CANDLELIGHT_TEMP" ]] && break
    sleep 0.2
  done
  omarchy-shell -q nightlight refresh >/dev/null 2>&1 || true
}

restore_candlelight_warmth() {
  command -v hyprctl >/dev/null 2>&1 || return 0
  [[ -f $BACKUP_DIR/nightlight-prev ]] || return 0

  local prev
  prev=$(<"$BACKUP_DIR/nightlight-prev")
  if [[ $prev == "off" ]]; then
    hyprctl hyprsunset temperature 6500 >/dev/null 2>&1 || true
    hyprctl hyprsunset identity >/dev/null 2>&1 || true
    omarchy-shell -q nightlight refresh >/dev/null 2>&1 || true
  fi
}

if [[ $THEME_NAME == "omarchmas" ]]; then
  if [[ ! -f $ACTIVE_MARKER ]]; then
    mkdir -p "$BACKUP_DIR" "$BRANDING_DIR"
    backup_file "$STARSHIP_DST" "starship.toml"
    backup_file "$SCREENSAVER_DST" "screensaver.txt"
    backup_file "$ABOUT_DST" "about.txt"
  fi

  mkdir -p "$BRANDING_DIR"
  [[ -f $ASSETS_DIR/omarchmas-starship.toml ]] && cp "$ASSETS_DIR/omarchmas-starship.toml" "$STARSHIP_DST"
  [[ -f $ASSETS_DIR/screensaver.txt ]] && cp "$ASSETS_DIR/screensaver.txt" "$SCREENSAVER_DST"
  [[ -f $ASSETS_DIR/about.txt ]] && cp "$ASSETS_DIR/about.txt" "$ABOUT_DST"

  if [[ ! -f $ACTIVE_MARKER ]]; then
    apply_candlelight_warmth || true
    : >"$ACTIVE_MARKER"
  fi
else
  if [[ -f $ACTIVE_MARKER ]]; then
    restore_file "$STARSHIP_DST" "starship.toml"
    restore_file "$SCREENSAVER_DST" "screensaver.txt"
    restore_file "$ABOUT_DST" "about.txt"
    restore_candlelight_warmth || true
    rm -f "$ACTIVE_MARKER"
  fi
fi
