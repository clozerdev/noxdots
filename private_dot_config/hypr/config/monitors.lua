local internal = "eDP-1"
local primary = "HDMI-A-1"
local secondary = "DP-1"

-- Default configuration for any monitor
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

-- Select the highest refresh rate at the preferred resolution
local function best_mode(monitor)
	local modes = monitor.available_modes
	local width = monitor.width
	local height = monitor.height

	for _, mode in ipairs(modes) do
		if mode.preferred then
			width = mode.width
			height = mode.height
			break
		end
	end

	local best = nil

	for _, mode in ipairs(modes) do
		if mode.width == width and mode.height == height then
			if not best or mode.refresh_rate > best.refresh_rate then
				best = mode
			end
		end
	end

	if not best then
		return "preferred", width
	end

	return string.format("%dx%d@%.3f", best.width, best.height, best.refresh_rate), best.width
end

-- Identify external monitors
local function is_external(name)
	return name:match("^HDMI") or name:match("^DP%-") or name:match("^DVI") or name:match("^VGA")
end

-- Monitor state
local configured = {}
local internal_disabled = nil
local workspace_targets = {}

-- Configure a monitor only when its configuration changes
local function configure_monitor(name, mode, position)
	local state = mode .. ":" .. position

	if configured[name] == state then
		return
	end

	configured[name] = state

	hl.monitor({
		output = name,
		mode = mode,
		position = position,
		scale = 1,
	})
end

-- Assign workspaces to the available monitors
local function configure_workspaces(main, auxiliary, enabled)
	local targets = {}

	for i = 1, 10 do
		local target = i <= 4 and main or auxiliary
		targets[i] = target

		if workspace_targets[i] ~= target then
			hl.workspace_rule({
				workspace = tostring(i),
				monitor = target,
				persistent = false,
				default = i == 1 or (i == 5 and main ~= auxiliary),
			})
		end
	end

	workspace_targets = targets

	-- Relocate existing workspaces when the monitor layout changes
	for _, ws in ipairs(hl.get_workspaces()) do
		local target = ws.id and targets[ws.id]

		if target and enabled[target] and ws.monitor and ws.monitor.name ~= target then
			hl.dispatch(hl.dsp.workspace.move({
				workspace = ws.addressable_name,
				monitor = target,
			}))
		end
	end
end

-- Update monitor configuration
local function update_monitors()
	local connected = {}
	local enabled = {}
	local external = {}

	for _, monitor in ipairs(hl.get_monitors()) do
		if monitor.enabled then
			enabled[monitor.name] = true

			if is_external(monitor.name) then
				connected[monitor.name] = monitor
				table.insert(external, monitor.name)
			end
		end
	end

	table.sort(external)

	local has_external = #external > 0
	local dual_monitor = connected[primary] and connected[secondary]

	-- Remove disconnected monitors from the configuration cache
	for name in pairs(configured) do
		if not connected[name] then
			configured[name] = nil
		end
	end

	-- Calculate the width of the left monitor
	local secondary_width = 0

	if dual_monitor then
		local _, width = best_mode(connected[secondary])
		secondary_width = width
	end

	-- Configure external monitors
	for _, name in ipairs(external) do
		local mode = best_mode(connected[name])
		local position = "auto"

		if dual_monitor then
			if name == secondary then
				position = "0x0"
			elseif name == primary then
				position = string.format("%dx0", secondary_width)
			end
		elseif #external == 1 then
			position = "0x0"
		end

		configure_monitor(name, mode, position)
	end

	-- Enable or disable the internal display
	if internal_disabled ~= has_external then
		internal_disabled = has_external

		hl.monitor({
			output = internal,
			mode = "preferred",
			position = "auto",
			scale = 1,
			disabled = internal_disabled,
		})
	end

	-- Select workspace destinations
	local main
	local auxiliary

	if dual_monitor then
		main = primary
		auxiliary = secondary
	elseif has_external then
		main = connected[primary] and primary or connected[secondary] and secondary or external[1]

		auxiliary = main
	else
		main = internal
		auxiliary = internal
	end

	configure_workspaces(main, auxiliary, enabled)
end

-- Events
hl.on("hyprland.start", update_monitors)
hl.on("config.reloaded", update_monitors)
hl.on("monitor.layout_changed", update_monitors)
