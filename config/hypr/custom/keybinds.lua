-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- ScrollOverview (niri-like overview): SUPER + W
hl.unbind("SUPER + W")
hl.bind("SUPER + W", function()
    hl.plugin.scrolloverview.overview("toggle all")
end, { description = "Overview: Toggle ScrollOverview" })

--##! split-monitor-workspaces (Lua plugin package in ~/.config/hypr/plugins)
-- Per-monitor workspaces: SUPER+1..5 switch, SUPER+SHIFT+1..5 move silently
package.path = package.path .. ";/home/einel256/.config/hypr/plugins/?.lua;"
    .. "/home/einel256/.config/hypr/plugins/?/init.lua;"
    .. "/home/einel256/.config/hypr/plugins/split-monitor-workspaces/?.lua"
local smw = require("split-monitor-workspaces")
smw.setup({
    workspace_count = 5,
    enable_notifications = false,
})
for i = 1, 5 do
    local n = tostring(i)
    -- Lua-API binds do not replace existing same-key binds, so unbind the dots SUPER+1..10 first
    hl.unbind("SUPER + " .. n)
    hl.bind("SUPER + " .. n, smw.workspace(n), { description = "Workspace: Focus " .. n .. " (monitor-local)" })
    hl.unbind("SUPER + SHIFT + " .. n)
    hl.bind("SUPER + SHIFT + " .. n, smw.move_to_workspace_silent(n), { description = "Window: Send to workspace " .. n .. " (monitor-local, silent)" })
end

--##! easymotion: REMOVED — plugin cannot build against Hyprland 0.57.2 (upstream not updated)

local directional_keys = { "Left", "Down", "Up", "Right", "H", "J", "K", "L" }
local directions = { "l", "d", "u", "r", "l", "d", "u", "r" }
local workspace_dirs = { "r-1", "r+1", "r-1", "r+1", "r-1", "r+1", "r-1", "r+1" }

local function focus_vertical_or_change_workspace(direction)
    return function()
        local active = hl.get_active_window()
        local workspace = active and active.workspace or hl.get_active_workspace()
        if not workspace then return end

        local can_focus_in_direction = false
        if active and active.at and active.size then
            local active_center_y = active.at.y + active.size.y / 2
            for _, window in ipairs(hl.get_workspace_windows(workspace)) do
                if window.address ~= active.address and window.accepts_input
                    and window.at and window.size
                    and (not active.monitor or not window.monitor or window.monitor.id == active.monitor.id) then
                    local window_center_y = window.at.y + window.size.y / 2
                    if (direction == "d" and window_center_y > active_center_y)
                        or (direction == "u" and window_center_y < active_center_y) then
                        can_focus_in_direction = true
                        break
                    end
                end
            end
        end

        if can_focus_in_direction then
            hl.dispatch(hl.dsp.focus({ direction = direction }))
        else
            hl.dispatch(hl.dsp.focus({ workspace = direction == "d" and "r+1" or "r-1" }))
        end
    end
end

for i, key in ipairs(directional_keys) do
    hl.unbind("SUPER + " .. key)
    local direction = directions[i]
    local action = (direction == "u" or direction == "d")
        and focus_vertical_or_change_workspace(direction)
        or hl.dsp.focus({ direction = direction })
    hl.bind("SUPER + " .. key, action,
        { description = "Window: Focus " .. key })
    hl.unbind("ALT + " .. key)
    hl.unbind("CTRL + SUPER + " .. key)
    hl.bind("ALT + " .. key, hl.dsp.focus({ workspace = workspace_dirs[i] }),
        { description = "Workspace: Focus " .. (workspace_dirs[i] == "r-1" and "previous" or "next") })
end

--##! Move window to next/previous workspace: SUPER + SHIFT + Down/Up
hl.unbind("SUPER + SHIFT + Down")
hl.unbind("SUPER + SHIFT + Up")
hl.bind("SUPER + SHIFT + Down", hl.dsp.window.move({ workspace = "r+1", silent = true }), { description = "Window: Send to workspace below" })
hl.bind("SUPER + SHIFT + Up", hl.dsp.window.move({ workspace = "r-1", silent = true }), { description = "Window: Send to workspace above" })

--##! pyprland scratchpad: SUPER + ALT + D
hl.bind("SUPER + ALT + D", hl.dsp.exec_cmd("pypr toggle term"), { description = "Scratchpad: Toggle terminal (pypr)" })

--##! pyprland lost_windows: SUPER + ALT + A
-- Brings "lost" floating windows (out of reach, e.g. after monitor changes) to the current workspace
hl.bind("SUPER + ALT + A", hl.dsp.exec_cmd("pypr attract_lost"), { description = "Windows: Attract lost floating windows (pypr)" })

hl.bind("SUPER + ALT + Z", hl.dsp.exec_cmd("/home/einel256/.config/hypr/scripts/cycle-layout.sh"), { description = "Layout: Cycle dwindle, centered master, monocle, scrolling" })

hl.unbind("SUPER + mouse_up")
hl.unbind("SUPER + mouse_down")
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "r-1" }), { description = "Workspace: Focus Up" })
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "r+1" }), { description = "Workspace: Focus Down" })


--##! hyprgrass: 3-finger vertical swipe switches workspaces (matches vertical layout)
hl.plugin.hyprgrass.gesture {
    pattern = { kind = "swipe", fingers = 3, direction = "down" },
    action = "workspace",
}
hl.plugin.hyprgrass.gesture {
    pattern = { kind = "swipe", fingers = 3, direction = "up" },
    action = "workspace",
}
-- 3-finger tap toggles floating
hl.plugin.hyprgrass.bind {
    pattern = { kind = "tap", fingers = 3 },
    action = hl.dsp.window.float(),
}

--##! hyprshade: blue light filter toggle
hl.bind("SUPER + ALT + N", hl.dsp.exec_cmd("/home/einel256/.local/bin/hyprshade toggle blue-light-filter"), { description = "Shader: Toggle orange (blue light filter)" })
hl.bind("SUPER + ALT + V", hl.dsp.exec_cmd("/home/einel256/.local/bin/hyprshade toggle vibrance"), { description = "Shader: Toggle vibrance" })

--##! hyprshade extra shaders (files in ~/.config/hypr/shaders)
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("/home/einel256/.local/bin/hyprshade toggle crt"), { description = "Shader: CRT" })
hl.bind("SUPER + ALT + B", hl.dsp.exec_cmd("/home/einel256/.local/bin/hyprshade toggle grain"), { description = "Shader: Film grain" })
hl.bind("SUPER + ALT + X", hl.dsp.exec_cmd("/home/einel256/.local/bin/hyprshade toggle invert"), { description = "Shader: Invert colors" })
hl.bind("SUPER + ALT + M", hl.dsp.exec_cmd("/home/einel256/.local/bin/hyprshade toggle grayscale"), { description = "Shader: Grayscale" })
