#!/usr/bin/env bash
set -euo pipefail

THEME_NAME="${1:-}"
CURRENT_THEME_NAME_PATH="$HOME/.local/state/omarchy/current/theme.name"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-4.0"
GTK_CSS="$CONFIG_DIR/gtk.css"
THEME_CSS="$HOME/.config/omarchy/themes/ethereal-longing/gtk/gtk.css"

BEGIN='/* ETHEREAL LONGING GTK BEGIN */'
END='/* ETHEREAL LONGING GTK END */'

# Ignore stale or delayed theme hooks.
if [[ ! -f "$CURRENT_THEME_NAME_PATH" ]] ||
   [[ "$(cat "$CURRENT_THEME_NAME_PATH")" != "$THEME_NAME" ]]; then
  exit 0
fi

if [[ "$THEME_NAME" == "ethereal-longing" && ! -f "$THEME_CSS" ]]; then
  printf 'Ethereal Longing GTK: theme CSS not found: %s\n' "$THEME_CSS" >&2
  exit 1
fi

if [[ ! -f "$GTK_CSS" && "$THEME_NAME" != "ethereal-longing" ]]; then
  exit 0
fi

mkdir -p "$CONFIG_DIR"

if [[ -f "$GTK_CSS" ]]; then
  begin_count=$(grep -Fxc -- "$BEGIN" "$GTK_CSS" || true)
  end_count=$(grep -Fxc -- "$END" "$GTK_CSS" || true)

  if [[ "$begin_count" != "$end_count" || "$begin_count" -gt 1 ]]; then
    printf 'Ethereal Longing GTK: invalid or duplicated CSS markers. No changes made.\n' >&2
    exit 1
  fi

  if [[ "$begin_count" == "1" ]]; then
    begin_line=$(grep -nFx -- "$BEGIN" "$GTK_CSS" | cut -d: -f1)
    end_line=$(grep -nFx -- "$END" "$GTK_CSS" | cut -d: -f1)

    if (( begin_line >= end_line )); then
      printf 'Ethereal Longing GTK: CSS markers are out of order. No changes made.\n' >&2
      exit 1
    fi
  fi
fi

tmp=$(mktemp "$CONFIG_DIR/.gtk.css.XXXXXX")
trap 'rm -f "$tmp"' EXIT

if [[ -f "$GTK_CSS" ]]; then
  awk -v begin="$BEGIN" -v end="$END" '
    $0 == begin { inside = 1; next }
    $0 == end   { inside = 0; next }
    !inside     { print }
  ' "$GTK_CSS" > "$tmp"

  chmod --reference="$GTK_CSS" "$tmp"
else
  : > "$tmp"
  chmod 644 "$tmp"
fi

if [[ "$THEME_NAME" == "ethereal-longing" ]]; then
  printf '\n%s\n' "$BEGIN" >> "$tmp"
  cat "$THEME_CSS" >> "$tmp"
  printf '\n%s\n' "$END" >> "$tmp"
fi

# Check again before replacing the user's GTK stylesheet.
if [[ ! -f "$CURRENT_THEME_NAME_PATH" ]] ||
   [[ "$(cat "$CURRENT_THEME_NAME_PATH")" != "$THEME_NAME" ]]; then
  exit 0
fi

mv -f "$tmp" "$GTK_CSS"
trap - EXIT
