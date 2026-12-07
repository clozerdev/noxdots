local mod = "SUPER"
local ipc = "noctalia msg "

-- Applications
hl.bind(mod .. " + Return", hl.dsp.exec_cmd("kitty"))

-- Windows
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen", layout_aware = false }))
hl.bind(
	mod .. " + SHIFT + F",
	hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized", layout_aware = false })
)
hl.bind(mod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }))

-- Window navigation
local directions = { H = "l", J = "d", K = "u", L = "r" }
for key, direction in pairs(directions) do
	-- Focus window
	hl.bind(mod .. " + " .. key, function()
		local workspace = hl.get_active_workspace()

		if workspace and workspace.tiled_layout == "monocle" then
			local previous = direction == "l" or direction == "u"

			hl.dispatch(hl.dsp.layout(previous and "cycleprev" or "cyclenext"))
		else
			hl.dispatch(hl.dsp.focus({ direction = direction }))
		end
	end)

	-- Move window
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
end

-- Toggle Dwindle / Monocle
hl.bind(mod .. " + W", function()
	local workspace = hl.get_active_workspace()
	if not workspace then
		return
	end

	local layout = workspace.tiled_layout == "monocle" and "dwindle" or "monocle"
	hl.workspace_rule({ workspace = workspace.addressable_name, layout = layout })
end)

-- Toggle split
hl.bind(mod .. " + E", hl.dsp.layout("togglesplit"))

-- Resize
hl.bind(mod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	local step = 10

	hl.bind("H", hl.dsp.window.resize({ x = -step, y = 0, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = step, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -step, relative = true }), { repeating = true })
	hl.bind("L", hl.dsp.window.resize({ x = step, y = 0, relative = true }), { repeating = true })

	-- Exit resize mode
	hl.bind("Escape", hl.dsp.submap("reset"))
	hl.bind("Return", hl.dsp.submap("reset"))
end)

-- Workspaces
for i = 1, 10 do
	local key = i % 10

	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Mouse
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Noctalia
hl.bind(mod .. " + D", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mod .. " + S", hl.dsp.exec_cmd(ipc .. "panel-toggle control-center"))
hl.bind(mod .. " + comma", hl.dsp.exec_cmd(ipc .. "settings-toggle"))

-- Media
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. "volume-mute"))

-- Screenshots
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind(mod .. " + SHIFT + P", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))

-- Wallpaper and themes
hl.bind(mod .. " + T", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))

-- Session
hl.bind(mod .. " + P", hl.dsp.exec_cmd(ipc .. "panel-toggle session"))
hl.bind(mod .. " + CTRL + L", hl.dsp.exec_cmd(ipc .. "session lock"))
hl.bind(mod .. " + SHIFT + E", hl.dsp.exit())
