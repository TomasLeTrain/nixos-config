-- Home Manager appends this to hypr/hyprland.lua and supplies the systemd
-- session startup/shutdown hooks. Requires Hyprland's native Lua config API.
local mod = "SUPER"
local terminal = "alacritty"
local calculator = "speedcrunch"
local fileManager = "dolphin"
local menu = "$(tofi-drun --fuzzy-match true)"
local randomWallpaper = "awww img ~/wallpapers/$(ls ~/wallpapers | shuf -n 1)"
local scripts = "~/.config/hypr/scripts"

-- Monitors
hl.monitor({ output = "eDP-1", mode = "2560x1600@59.99Hz", position = "auto", scale = 2 })
hl.monitor({ output = "HDMI-A-1", mode = "highres@highrr", position = "auto", scale = 1 })
hl.monitor({ output = "DP-3", mode = "highres@highrr", position = "auto", scale = 1 })
hl.monitor({
    output = "desc:Sceptre Tech Inc Sceptre M27   NM275BIQ0001",
    mode = "1920x1080@165.00Hz",
    position = "auto",
    scale = 1,
})

hl.env("HYPRCURSOR_THEME", "catppuccin-mocha-lavender-cursors")
hl.env("HYPRCURSOR_SIZE", "32")

-- Start these only on compositor startup; config reloads must not restart them.
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("quickshell")
end)

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 15,
        border_size = 4,
        col = {
            active_border = { colors = { "rgba(0033ff99)", "rgba(aa00ff99)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "scrolling",
    },
    decoration = {
        rounding = 11,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = false },
        blur = {
            enabled = true,
            size = 20,
            passes = 1,
            xray = true,
            vibrancy = 0.1696,
        },
    },
    animations = { enabled = true },
    dwindle = { preserve_split = true },
    scrolling = { column_width = 0.8 },
    master = { new_status = "master" },
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = true,
    },
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0.7,
        accel_profile = "flat",
        touchpad = {
            natural_scroll = true,
            tap_and_drag = true,
        },
    },
    gestures = {
        workspace_swipe_forever = true,
        workspace_swipe_direction_lock = false,
        workspace_swipe_cancel_ratio = 0.15,
        scrolling = {
            move_snap_to_grid = true,
            move_snap_cursor = true,
        },
    },
})

-- Curves must be registered before the animations that use them.
hl.curve("windowIn", { type = "bezier", points = { { 0.06, 0.71 }, { 0.25, 1 } } })
hl.curve("windowResize", { type = "bezier", points = { { 0.04, 0.67 }, { 0.38, 1 } } })
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("workspaceBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.08 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 1.8, bezier = "windowIn", style = "slide right" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.8, bezier = "windowIn", style = "slide down" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1.8, bezier = "windowResize" })
hl.animation({ leaf = "fade", enabled = true, speed = 1.5, bezier = "default" })
hl.animation({ leaf = "layers", enabled = true, speed = 4, bezier = "windowIn", style = "slide" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2, bezier = "workspaceBezier", style = "slidevert" })

hl.gesture({ fingers = 3, direction = "vertical", action = "workspace" })
-- The Lua API names the old scrollMove action scroll_move.
hl.gesture({ fingers = 3, direction = "horizontal", scale = 4.0, action = "scroll_move" })

-- Applications and window actions
hl.bind(mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + semicolon", hl.dsp.window.close())
hl.bind(mod .. " + M", hl.dsp.exit())
hl.bind(mod .. " + O", hl.dsp.exec_cmd("obsidian"))
hl.bind(mod .. " + SHIFT + C", hl.dsp.exec_cmd(calculator))
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind(mod .. " + SHIFT + Return", hl.dsp.exec_cmd("firefox"))
hl.bind(mod .. " + CTRL + Return", hl.dsp.exec_cmd("firefox -p school"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + U", hl.dsp.layout("togglesplit"))
hl.bind("XF86Calculator", hl.dsp.exec_cmd(calculator))
hl.bind("Help", hl.dsp.exec_cmd(randomWallpaper))

-- Workspaces 1-10 (0 selects workspace 10). Moving a window follows it.
for workspace = 1, 10 do
    local key = workspace % 10
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

-- Vim-style focus and movement
local directions = { h = "left", j = "down", k = "up", l = "right" }
for key, direction in pairs(directions) do
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = direction }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
end

hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. " + SHIFT + n", hl.dsp.exec_cmd(scripts .. "/vpn.sh"))
hl.bind(mod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))
hl.bind("ALT + Tab", hl.dsp.focus({ workspace = "previous" }))

-- Move/resize with mod + LMB/RMB and dragging.
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Repeat volume/brightness keys and allow multimedia keys while locked.
local repeatLocked = { repeating = true, locked = true }
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), repeatLocked)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), repeatLocked)
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%+"), repeatLocked)
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"), repeatLocked)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), repeatLocked)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), repeatLocked)

local locked = { locked = true }
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), locked)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), locked)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), locked)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), locked)

-- Disable layer animations for the launcher and screenshot selection.
hl.layer_rule({ name = "no-launcher-animation", match = { namespace = "launcher" }, no_anim = true })
hl.layer_rule({ name = "no-selection-animation", match = { namespace = "selection" }, no_anim = true })
hl.window_rule({ name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize" })
