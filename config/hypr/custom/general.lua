-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

hl.on("hyprland.start", function()
    hl.exec_cmd("sleep 1 && hyprctl keyword general:layout dwindle")
end)
hl.on("config.reloaded", function()
    hl.exec_cmd("sleep 1 && hyprctl keyword general:layout dwindle")
end)

hl.config({ master = { orientation = "center" } })

-- Manually built plugins (built against Hyprland 0.57.2 headers, loaded without hyprpm)
hl.plugin.load("/home/einel256/.config/hypr/plugins/hyprland-scroll-overview-src/scrolloverview.so")

-- フルスクリーン時に HDR へ自動切替すると、モニタがモード切替で一瞬暗転するため無効化
-- (Hyprland 0.57 の render:cm_auto_hdr デフォルト=1 が原因)
hl.config({
    render = {
        cm_auto_hdr = 0,
    },
})

-- スクローリングレイアウトでフルスクリーン中でも SUPER+矢印 でフォーカス移動を許可
hl.config({
    binds = {
        movefocus_cycles_fullscreen = true,
    },
})

-- Workspaces slide vertically (up/down) when switching, matching ALT+Up/Down binds
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    bezier = "menu_decel",
    style = "slidevert",
})

-- hyprgrass: touchpad gestures (built against 0.57.2, manual build)
-- https://github.com/horriblename/hyprgrass
hl.plugin.load("/home/einel256/.config/hypr/plugins/hyprgrass/build/src/libhyprgrass.so")
hl.config({
    plugin = {
        hyprgrass = {
            sensitivity = 1.0,
        },
    },
    gestures = {
        workspace_swipe_touch = true,
        workspace_swipe_cancel_ratio = 0.15,
    },
})
