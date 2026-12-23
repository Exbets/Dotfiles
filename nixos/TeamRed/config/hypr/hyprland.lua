-------------------------
--- HYPRLAND LUA TEST ---
-------------------------
--
----------------
--- MONITORS ---
----------------

hl.monitor({ output = "DP-3", mode = "2560x1440@165", position = "0x0", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@144", position = "-1920x0", scale = 1 })

-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("wayle panel start")
    hl.exec_cmd("wl-paste --type text --watch cliphist store") -- Stores only text data
    hl.exec_cmd("wl-paste --type image --watch cliphist store") -- Stores only image data
    hl.exec_cmd("hyprpaper")
end)

---------------------
--- ENV VARIABLES ---
---------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRSHOT_DIR", "/home/dom/Pictures/Screenshots")
hl.env("GDK_WAYLAND_DISABLE", "ext_background_effect_manager_v1")

---------------------
--- LOOK AND FEEL ---
---------------------

-- COLOURS
local colours = {
    background = "#050512",
    foreground = "#ace6f3",

    color0  = "#050512",
    color1  = "#2A519E",
    color2  = "#585EA0",
    color3  = "#3A6BCE",
    color4  = "#A66D88",
    color5  = "#2A9FE8",
    color6  = "#5E9BE1",
    color7  = "#ace6f3",
    color8  = "#78a1aa",
    color9  = "#2A519E",
    color10 = "#585EA0",
    color11 = "#3A6BCE",
    color12 = "#A66D88",
    color13 = "#2A9FE8",
    color14 = "#5E9BE1",
    color15 = "#ace6f3",
}

-- CONFIG
hl.config({
    general = {
        gaps_in = 10,
        gaps_out = 14,
        border_size = 3,
        layout = "dwindle",
        resize_on_border = true,

        col = {
            active_border = colours.color11,
            inactive_border = "rgba(ffffffff)",
        },
    },

    decoration = {
        rounding = 10,
        active_opacity = 1.0,
        inactive_opacity = 0.8,
        fullscreen_opacity = 1.0,

        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = true,
            xray = true,
        },

        shadow = {
            enabled = true,
            range = 30,
            render_power = 3,
            color = 0x66000000,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    binds = {
        workspace_back_and_forth = 1,
        allow_workspace_cycles = true,
        pass_mouse_when_bound = false,
    },

    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        sensitivity = 0.0,
        natural_scroll = false,
    },
})

------------------
--- ANIMATIONS ---
------------------

-- BEZIER CURVES
hl.curve("wind", {
    type = "bezier",
    points = {
        {0.05, 0.9},
        {0.1, 1.05},
    },
})

hl.curve("winIn", {
    type = "bezier",
    points = {
        {0.1, 1.1},
        {0.1, 1.1},
    },
})

hl.curve("winOut", {
    type = "bezier",
    points = {
        {0.3, -0.3},
        {0, 1},
    },
})

hl.curve("liner", {
    type = "bezier",
    points = {
        {1, 1},
        {1, 1},
    },
})

-- WINDOW ANIMATIONS
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "wind",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "winIn",
    style = "slide",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "winOut",
    style = "slide",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "wind",
    style = "slide",
})


-- BORDER ANIMATIONS
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 1,
    bezier = "liner",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 30,
    bezier = "liner",
    style = "once",
})


-- FADE ANIMATIONS
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 10,
    bezier = "default",
})


-- WORKSPACE ANIMATIONS
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 5,
    bezier = "wind",
})

----------------
--- KEYBINDS ---
----------------

local mainMod = "SUPER"
local resizeAmount = 100

local function resize(x, y)
    return function()
        hl.dispatch(hl.dsp.window.resize({
            x = x,
            y = y,
            relative = true,
        }))
    end
end

-- APPLICATIONS
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("librewolf"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("code"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("rofi -show drun -show-icons"))

-- WINDOWS
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + W", hl.dsp.window.float())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())

hl.bind(mainMod .. " + SHIFT + right", resize(resizeAmount, 0))
hl.bind(mainMod .. " + SHIFT + left", resize(-resizeAmount, 0))
hl.bind(mainMod .. " + SHIFT + down", resize(0, resizeAmount))
hl.bind(mainMod .. " + SHIFT + up", resize(0, -resizeAmount))

hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- ACTIONS
hl.bind(mainMod .. " + TAB", hl.dsp.group.next())
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m output -m active"))
hl.bind(mainMod .. " + CTRL + PRINT", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))

-- WORKSPACES
for i = 1, 10 do
    local key = tostring(i % 10)

    hl.bind(
        mainMod .. " + " .. key,
        hl.dsp.focus({ workspace = i })
    )
end

-- MOVE ACTIVE WINDOW
for i = 1, 10 do
    local key = tostring(i % 10)

    hl.bind(
        mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({
            workspace = i,
            follow = false,
        })
    )
end

-- SPECIAL WORKSPACES
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special(""))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({
    workspace = "special",
}))

hl.bind(mainMod .. " + D", hl.dsp.workspace.toggle_special("magic"))

hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.move({
    workspace = "special:magic",
}))

-- SCROLLING
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({
    workspace = "e+1",
}))

hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({
    workspace = "e-1",
}))

-- MOUSE MOVEMENT
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), {
    mouse = true,
})

hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), {
    mouse = true,
})

-- VOLUME
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true })

-----------------------
--- WORKSPACE RULES ---
-----------------------

hl.workspace_rule({ workspace = "1", monitor = "DP-3", default = true, persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-3" })
hl.workspace_rule({ workspace = "3", monitor = "DP-3" })
hl.workspace_rule({ workspace = "4", monitor = "DP-3" })
hl.workspace_rule({ workspace = "5", monitor = "DP-3" })

hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-1" })

--------------------
--- WINDOW RULES ---
--------------------

hl.window_rule({
    match = {
        class = "^(org.gnome.Calculator)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "^(org.pulseaudio.pavucontrol)$",
    },
    float = true,
})