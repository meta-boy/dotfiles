-- ========================================
--     KEYBINDINGS (i3 defaults, Mod = SUPER)
-- ========================================
-- Original bnsplits binds backed up as keybindings.lua.orig

local json = require("hyprland.lua.utils.json")
local mod = "SUPER"
local term = "ghostty"

local function b(keys, dsp, desc, opts)
	opts = opts or {}
	opts.description = desc
	hl.bind(keys, dsp, opts)
end

-- ---------- i3 core ----------
b(mod .. " + RETURN", hl.dsp.exec_cmd(term), "Launch terminal")
b(mod .. " + SHIFT + Q", hl.dsp.window.close(), "Kill focused window")
b(mod .. " + D", hl.dsp.global("quickshell:launcher-toggle"), "Application launcher")
b(mod .. " + SPACE", hl.dsp.global("quickshell:launcher-toggle"), "Application launcher (alt)")

-- focus: j k l ; and arrows (i3 default)
local dirs = {
	{ "J", "LEFT", "left" },
	{ "K", "DOWN", "down" },
	{ "L", "UP", "up" },
	{ "SEMICOLON", "RIGHT", "right" },
}
for _, d in ipairs(dirs) do
	b(mod .. " + " .. d[1], hl.dsp.focus({ direction = d[3] }), "Focus " .. d[3])
	b(mod .. " + " .. d[2], hl.dsp.focus({ direction = d[3] }), "Focus " .. d[3])
	b(mod .. " + SHIFT + " .. d[1], hl.dsp.window.move({ direction = d[3] }), "Move window " .. d[3])
	b(mod .. " + SHIFT + " .. d[2], hl.dsp.window.move({ direction = d[3] }), "Move window " .. d[3])
end

-- split / layout
b(mod .. " + H", hl.dsp.layout("preselect r"), "Split horizontal (next window right)")
b(mod .. " + V", hl.dsp.layout("preselect d"), "Split vertical (next window below)")
b(mod .. " + E", hl.dsp.layout("togglesplit"), "Toggle split direction")
b(mod .. " + W", hl.dsp.group.toggle(), "Tabbed (toggle group)")
b(mod .. " + S", hl.dsp.group.toggle(), "Stacking (toggle group)")
b(mod .. " + TAB", hl.dsp.group.next(), "Next tab in group")
b(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }), "Toggle fullscreen")
b(mod .. " + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }), "Toggle floating")

-- workspaces 1..10
for i = 1, 10 do
	local key = tostring(i % 10)
	b(mod .. " + " .. key, hl.dsp.focus({ workspace = i }), "Go to workspace " .. i)
	b(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }), "Move window to workspace " .. i)
end

-- scratchpad
b(mod .. " + SHIFT + MINUS", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }), "Move to scratchpad")
b(mod .. " + MINUS", hl.dsp.workspace.toggle_special("scratchpad"), "Show scratchpad")

-- reload / restart / exit
b(mod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprctl reload"), "Reload config")
b(mod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload; $BN_SCRIPTS/qs-nothp kill; $BN_SCRIPTS/qs-nothp"), "Restart (reload + Quickshell)")
b(mod .. " + SHIFT + E", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"), "Exit Hyprland")

-- resize mode (Mod+r), i3 keys: j/← shrink width, k/↓ grow height, l/↑ shrink height, ;/→ grow width
hl.define_submap("resize", function()
	local step = 20
	local r = {
		{ "J", "LEFT", -step, 0 },
		{ "K", "DOWN", 0, step },
		{ "L", "UP", 0, -step },
		{ "SEMICOLON", "RIGHT", step, 0 },
	}
	for _, k in ipairs(r) do
		local d = hl.dsp.window.resize({ x = k[3], y = k[4], relative = true })
		hl.bind(k[1], d, { repeating = true })
		hl.bind(k[2], d, { repeating = true })
	end
	hl.bind("RETURN", hl.dsp.submap("reset"))
	hl.bind("ESCAPE", hl.dsp.submap("reset"))
	hl.bind(mod .. " + R", hl.dsp.submap("reset"))
end)
b(mod .. " + R", hl.dsp.submap("resize"), "Resize mode")

-- mouse (i3 floating_modifier)
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ---------- bnsplits extras, moved off i3 keys ----------
b(mod .. " + F1", hl.dsp.global("quickshell:launcher-keybinds"), "Show keybindings")
b(mod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("ghostty -e $BN_SCRIPTS/tmux-main"), "Main tmux session")
b(mod .. " + CONTROL + RETURN", hl.dsp.exec_cmd(term, { float = true }), "Floating terminal")
b(mod .. " + N", hl.dsp.exec_cmd("nautilus --new-window"), "File manager")
b(mod .. " + SHIFT + N", hl.dsp.global("quickshell:launcher-files"), "Browse files")
b(mod .. " + CONTROL + V", hl.dsp.global("quickshell:launcher-clipboard"), "Clipboard history")
b(mod .. " + PERIOD", hl.dsp.global("quickshell:launcher-emojis"), "Emoji picker")
b(mod .. " + P", hl.dsp.global("quickshell:launcher-monitors"), "Display settings")
b(mod .. " + SHIFT + W", hl.dsp.global("quickshell:launcher-wallpaper"), "Select wallpaper")
b(mod .. " + CONTROL + W", hl.dsp.exec_cmd("$BN_SCRIPTS/select-wallpaper --random"), "Random wallpaper")
b(mod .. " + CONTROL + S", hl.dsp.global("quickshell:launcher-websearch"), "Web search")
b(mod .. " + CONTROL + T", hl.dsp.global("quickshell:launcher-translate"), "Translate")
b(mod .. " + CONTROL + Q", hl.dsp.global("quickshell:launcher-processes"), "Kill process selector")
b(mod .. " + CONTROL + N", hl.dsp.global("quickshell:launcher-tasks"), "Todos")
b(mod .. " + C", hl.dsp.exec_cmd("qs ipc call colorpicker hex"), "Pick color")
b(mod .. " + B", hl.dsp.exec_cmd("qs ipc call settings toggle hideTopBar"), "Toggle bar")
b(mod .. " + G", function()
	local general = json.load("general.json")
	general.big_gaps_out = not general.big_gaps_out
	json.set("general.json", nil, general)
end, "Toggle gaps")
b(mod .. " + X", function()
	if json.load("powersaver.json").enabled then return end
	local windowrules = json.load("rules.json").windowrules
	windowrules.xray = not windowrules.xray
	json.set("rules.json", "windowrules", windowrules)
end, "Toggle window x-ray")
b(mod .. " + CONTROL + B", function()
	if json.load("powersaver.json").enabled then return end
	local blur = json.load("decoration.json").blur
	blur.enabled = not blur.enabled
	json.set("decoration.json", "blur", blur)
end, "Toggle blur")
b(mod .. " + DELETE", hl.dsp.exec_cmd("loginctl lock-session"), "Lock screen")
b(mod .. " + SHIFT + S", hl.dsp.exec_cmd("qs ipc call screencapture region"), "Screenshot selection")
b("PRINT", hl.dsp.exec_cmd("qs ipc call screencapture region"), "Screenshot selection")
b("ALT + TAB", hl.dsp.global("quickshell:alttab-next"), "Window switcher next", { repeating = true })
b("ALT + SHIFT + TAB", hl.dsp.global("quickshell:alttab-previous"), "Window switcher previous", { repeating = true })
hl.bind("XF86Calculator", hl.dsp.global("quickshell:launcher-calculator"))

-- media / brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("qs ipc call volume increaseVolume 0.05 || wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("qs ipc call volume decreaseVolume 0.05 || wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("qs ipc call volume toggleVolumeMute || wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("qs ipc call volume toggleMicMute || wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("qs ipc call brightness increment 0.05 || brightnessctl s 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("qs ipc call brightness decrement 0.05 || brightnessctl s 5%-"), { locked = true, repeating = true })
