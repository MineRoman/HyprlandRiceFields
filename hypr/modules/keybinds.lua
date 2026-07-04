-- Set programs that you use
local terminal    	= "kitty"
local fileManagerT 	= "kitty -e yazi"
local fileManager	= "nautilus"
local menu        	= "rofi -show drun"
local browser		= "firefox"
local discord		= "discord --enable-features=UseOzonePlatform --ozone-platform=wayland"
local notes			= "obsidian"

------------------------------
---- KEYBINDINGS ----
------------------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal .. " --title 'fastfetch' --hold sh -c 'sleep 0 && fastfetch'"))
local closeWindowBind = hl.bind(mainMod .. " + X", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprctl kill"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(fileManagerT))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("killall waybar 2>/dev/null; waybar & disown"))
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(discord))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("hyprctl switchxkblayout at-translated-set-2-keyboard next"))


hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wppicker.sh"))


-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


-- Screenshot Setup

-- Region screenshot
hl.bind(
    mainMod .. " + S",
    hl.dsp.exec_cmd(
        [[bash -c '
        DIR="$HOME/Pictures/Screenshots"
        mkdir -p "$DIR"
        FILE="$DIR/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"
        hyprshot -m region -o "$DIR" -f "$(basename "$FILE")" &&
        wl-copy < "$FILE"
        ']]
    )
)

-- Full screen / current output screenshot
hl.bind(
    mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd(
        [[bash -c '
        DIR="$HOME/Pictures/Screenshots"
        mkdir -p "$DIR"
        FILE="$DIR/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"
        hyprshot -m output -m active -o "$DIR" -f "$(basename "$FILE")" &&
        wl-copy < "$FILE"
        ']]
    )
)
