# AGENTS.md

Hyprland dotfiles in **Lua config** (not hyprlang). Running version: check `hyprctl version` (currently 0.57.2).

## Where to edit
- `hyprland.lua` is the entrypoint; it loads `hyprland/*` (upstream, overwritten on dots-hyprland updates) then `custom/*`.
- **Put user changes in `custom/{env,execs,general,keybinds,rules,variables}.lua`**, never in `hyprland/`.
- `monitors.lua` and `hyprland-gui.lua` are loaded last (nwg-displays / HyprMod). `monitors.lua` holds the monitor layout: eDP-1 at `0x0` (left), HDMI-A-1 at `1920x0` (right).
- `scheme/current.lua` holds generated colors; `scripts/` and `utils/` are helpers.

## Verify changes
- Apply: `hyprctl reload` (must print `ok`).
- Errors: `hyprctl configerrors` (empty = clean).
- No build/test/lint suite; validation is reload + configerrors + `hyprctl monitors -j`.

## Gotchas
- Lua-API binds do **not** override existing binds. Call `hl.unbind("SUPER + X")` before `hl.bind(...)` for any key already bound in `hyprland/keybinds.lua` (see `custom/keybinds.lua`).
- Layout is `scrolling` with vertical workspaces (`slidevert`, ALT+Up/Down).
- Plugins are version-sensitive. Manually built `.so` files are loaded via `hl.plugin.load(...)` in `custom/general.lua`; Lua plugins (split-monitor-workspaces) via `package.path` + `require` in `custom/keybinds.lua`. Rebuild against the **running** Hyprland headers — `easymotion` is removed because it won't build.
- `hyprpm reload -n` and `pypr` start on `hyprland.start` (`custom/execs.lua`); pypr config is `pyprland.toml`.
