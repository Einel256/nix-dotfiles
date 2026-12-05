-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

hl.on("hyprland.start", function()
    -- pyprland (python plugin daemon): ~/.config/hypr/pyprland.toml
    hl.exec_cmd("pypr")
    hl.exec_cmd("python3 /home/einel256/.config/hypr/scripts/hotcorner-overview.py &")
end)
