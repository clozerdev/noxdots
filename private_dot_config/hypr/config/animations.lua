hl.config({ animations = { enabled = true }})

-- Curves
hl.curve("smooth", {
	type = "bezier",
	points = {
		{ 0.25, 0.80 },
		{ 0.25, 1.00 },
	},
})

hl.curve("bounce", {
	type = "bezier",
	points = {
		{ 0.34, 1.25 },
		{ 0.64, 1.00 },
	},
})

hl.curve("accelerate", {
	type = "bezier",
	points = {
		{ 0.40, 0.00 },
		{ 1.00, 1.00 },
	},
})

hl.curve("easeInOut", {
	type = "bezier",
	points = {
		{ 0.42, 0.00 },
		{ 0.58, 1.00 },
	},
})

hl.curve("workspace", {
	type = "bezier",
	points = {
		{0.25, 1.00},
		{0.50, 1.00},
	},
})

-- Workspaces
hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 3.5,
	bezier = "workspace",
	style = "slidefade 25%",
})

hl.animation({
	leaf = "specialWorkspace",
	enabled = true,
	speed = 3.5,
	bezier = "workspace",
	style = "slidefade 25%",
})

-- Windows
hl.animation({
	leaf = "windows",
	enabled = true,
	speed = 4,
	bezier = "smooth",
})

hl.animation({
	leaf = "windowsIn",
	enabled = true,
	speed = 4,
	bezier = "bounce",
	style = "popin 70%",
})

hl.animation({
	leaf = "windowsOut",
	enabled = true,
	speed = 2.5,
	bezier = "accelerate",
	style = "popin 70%",
})

hl.animation({
	leaf = "windowsMove",
	enabled = true,
	speed = 4,
	bezier = "smooth",
})

-- Opacity
hl.animation({
	leaf = "fade",
	enabled = true,
	speed = 4,
	bezier = "smooth",
})

-- Borders
hl.animation({
	leaf = "border",
	enabled = true,
	speed = 4.5,
	bezier = "smooth",
})

hl.animation({
	leaf = "borderangle",
	enabled = true,
	speed = 10,
	bezier = "easeInOut",
	style = "once",
})

-- Layer surfaces
hl.animation({
	leaf = "layersIn",
	enabled = true,
	speed = 5,
	bezier = "smooth",
	style = "slide",
})

hl.animation({
	leaf = "layersOut",
	enabled = true,
	speed = 3.5,
	bezier = "accelerate",
	style = "slide",
})
