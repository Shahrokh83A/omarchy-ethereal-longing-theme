# Ethereal Longing

*A love that only exists in dreams.*

Ethereal Longing is a dark, glass-inspired theme for Omarchy, combining warm crimson borders with violet interactive accents.

## Design

- **Backgrounds:** near-black and deep charcoal tones
- **Borders:** warm crimson (`#E06C75`)
- **Accent and interactive states:** violet (`#C678DD`)
- **Icons:** Yaru Purple
- **Transparency:** preserves the theme's configured `0.65` background alpha values
- **Desktop:** Omarchy / Hyprland

## Requirements

- Omarchy (tested with 4.5.0-3)
- Git
- GTK 4 (optional, for the included GTK stylesheet integration)

## Installation

Install the theme from this repository:

```bash
omarchy theme install https://github.com/Shahrokh83A/omarchy-ethereal-longing-theme.git
```

The optional GTK integration is installed separately because Omarchy does not automatically register theme hook scripts:

```bash
omarchy hook install theme-set \
  ~/.config/omarchy/themes/ethereal-longing/hooks/ethereal-longing-gtk.sh
```

Then activate the theme:

```bash
omarchy theme set ethereal-longing
```

The GTK hook manages only its marked section in `~/.config/gtk-4.0/gtk.css`. It preserves content outside that section and removes its own section when switching to another theme.

Review the hook before installing it. Hook scripts run with the permissions of your user account.

## Uninstallation

First switch to another installed theme:

```bash
omarchy theme set <another-theme>
```

Remove the optional GTK hook:

```bash
rm -f ~/.config/omarchy/hooks/theme-set.d/ethereal-longing-gtk.sh
```

Then remove Ethereal Longing:

```bash
omarchy theme remove ethereal-longing
```

## Repository contents

- `colors.toml` — shared color palette
- `shell.toml` — Omarchy shell and UI theme settings
- `icons.theme` — icon theme selection
- `gtk/gtk.css` — optional GTK 4 styling
- `hooks/ethereal-longing-gtk.sh` — optional GTK stylesheet integration
- `backgrounds/` — included wallpaper files

## Maintainer notes

- Keep the violet accent (`#C678DD`) distinct from the crimson active border (`#E06C75`).
- Keep the configured background alpha values unchanged unless a deliberate design revision is made.
- Do not add generated `hyprland.lua` files to this Git-installed theme. Omarchy generates themed configuration from its templates and `colors.toml`.
- Keep the GTK hook idempotent and preserve CSS outside its managed markers.

## License

The theme's code and configuration are released under the MIT License. See [LICENSE](LICENSE).

Wallpaper image rights and redistribution terms may differ from the code license. Verify the applicable rights for each image before redistributing it.
