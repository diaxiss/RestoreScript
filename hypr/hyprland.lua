local colors = require("colors")

----------------
--- MONITORS ---
----------------

hl.monitor({
    output = "DP-2",
    mode = "preferred",
    position = "-2560x0",
    scale = 1,
    disabled = 0,
--    mirror = "DP-3",
})

hl.monitor({
    output = "DP-3",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-------------------
--- MY PROGRAMS ---
-------------------

local terminal = "kitty"
local fileManager = "thunar"
local menu = "wofi --show=drun --lines=10 --prompt='' --insensitive --sort-order alphabetical --normal-window 1"

-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function ()
    hl.exec_cmd("waybar & hyprpaper")
    hl.exec_cmd("xwaylandvideobridge")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("xdg-desktop-portal-hyprland")
    hl.exec_cmd("flatpak run com.github.wwmm.easyeffects &")
end)

-- Discord screensharing fix

hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'catppuccin-mocha-mauve-standard+default'")
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'default'")
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

hl.env("XCURSOR_SIZE","24")
hl.env("HYPRCURSOR_SIZE","24")
hl.env("HYPRCURSOR_THEME","rose-pine-hyprcursor")
hl.env("QT_QPA_PLATFORMTHEME","qt6ct")

-------------------
--- PERMISSIONS ---
-------------------

hl.config({
    ecosystem = {
        no_update_news = true,
    }
})

---------------------
--- LOOK AND FEEL ---
---------------------

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,

        border_size = 3,
        col = {
            active_border = colors.mauve,
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = true,
    },

    decoration = {
        rounding = 0,
        
        shadow = {
            enabled = 0,
            range = 5,
            render_power = 4,
            color = colors.mauve,
            color_inactive = colors.base,
        },
        blur = {
          enabled = true,
          size = 20,
          passes = 4,
          ignore_opacity = true,
          new_optimizations = true
        }
    },

    animations = {
        enabled = true
    },
})

hl.curve("overshot", {type = "bezier", points = { {0.7,0.07},{0.15,1}}})

hl.animation({ leaf="windows", enabled = true, speed = 3, bezier = "overshot", style="slide" })
hl.animation({ leaf="fade", enabled = true, speed = 3, bezier = "overshot"})
hl.animation({ leaf="workspaces", enabled = true, speed = 2, bezier = "overshot", style="slidevert"})

hl.config({
    dwindle =  {
        preserve_split = true,
        force_split = true
    },
    master = {
    },
    misc = {
    },
})

-------------
--- INPUT ---
-------------

hl.config({
    input = {
        kb_layout = "us,hr,ru",
        kb_variant = ",,phonetic_YAZHERTY",
        kb_model = "",
        kb_options = "grp:win_space_toggle",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = {
            natural_scroll = true,
        },
    },
    gestures = {
    }
})

-------------------
--- KEYBINDINGS ---
-------------------

local mainMod = "SUPER"

-- Apps
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("pidof wofi || " .. menu))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))

hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- Layout
hl.bind(mainMod .. " + V", hl.dsp.window.float({action = "toggle"}))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({action = "toggle"}))

-- Hyprland utilities
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -o 'Pictures/Screenshots'"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("hyprshot -m output --mode active -o 'Pictures/Screenshots'"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a -f hex"))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left"}))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right"}))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up"}))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down"}))

for i = 1, 6 do
    local key = i % 6
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

------------------------------
--- WINDOWS AND WORKSPACES ---
------------------------------

-- Ignore maximize requests from apps. You'll probably like this.

local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- windowrule = tile = true, match:class steam, center = true, float = false

hl.window_rule({
    name = "opacity-rule",
    match = {
        class = ".*",
        fullscreen = false,
    },
    opacity = 0.9,
})

hl.config({
    xwayland = {
        force_zero_scaling = true
    },
})
