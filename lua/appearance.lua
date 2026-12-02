local c = require("lua.colors")

-- https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 6,
		gaps_out = 12,
		border_size = 2,
		-- The legacy alternatives remain commented in Modules/appearance.conf.
		col = {
			active_border = { colors = { c.primary, c.tertiary }, angle = 45 },
			inactive_border = (c.outline_variant:gsub("^0xff", "0x33")),
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "scrolling",
	},
	decoration = {
		rounding = 25,
		rounding_power = 4,
		active_opacity = 0.90,
		inactive_opacity = 0.80,
		dim_inactive = true,
		dim_strength = 0.1,
		shadow = { enabled = true, range = 15, render_power = 3, color = c.shadow },
		blur = {
			enabled = true,
			size = 5,
			passes = 2,
			new_optimizations = true,
			ignore_opacity = true,
			xray = false,
			popups = true,
			contrast = 1.8,
			vibrancy = 0.35,
			vibrancy_darkness = 0.35,
		},
	},
})
