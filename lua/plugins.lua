local c = require("lua.colors")

-- hyprexpo remains disabled, matching Modules/plugins.conf.
-- if hl.plugin.hyprexpo then
--   hl.plugin.hyprexpo.config({ columns = 3, gap_size = 10, bg_col = c.background, workspace_method = "center current", gesture_distance = 300 })
-- end

-- Hyprglass must already be loaded (for example via hyprpm reload) before this
-- module is evaluated. The guard keeps config verification and plugin-less
-- sessions safe while retaining every active Hyprglass setting.
--
if hl.plugin.hyprglass then
	local hg = hl.plugin.hyprglass
	hg.config({
		default_theme = "dark",
		default_preset = "liquid_glass",
		dark = { brightness = 0.88, contrast = 0.95, vibrancy = 0.25 },
		layers = { enabled = true },
	})
	hg.preset("liquid_glass", {
		glass_opacity = 0.85,
		blur_strength = 2.5,
		blur_iterations = 3,
		refraction_strength = 0.95,
		edge_thickness = 0.3,
		chromatic_aberration = 0.8,
		fresnel_strength = 0.9,
		specular_strength = 0.95,
		lens_distortion = 0.9,
		adaptive_boost = 0.1,
		vibrancy_darkness = 1,
		dark = { tint_color = tonumber(c.background), brightness = 1.2, contrast = 1.8, saturation = 1.3, vibrancy = 1 },
	})

	-- hg.layer("waybar", { preset = "liquid_glass", mask_threshold = 0.1 })
	-- hg.layer("swaync-control-center", { preset = "liquid_glass", mask_threshold = 0.5 })
	-- hg.layer("swaync-notification-window", { preset = "liquid_glass", mask_threshold = 0.5 })
	-- hg.layer("logout_dialog", { preset = "liquid_glass", mask_threshold = 0.5 })
	-- hg.layer("rofi", { preset = "liquid_glass" })
	-- hg.layer("swayosd", { preset = "liquid_glass" })
	hg.layer("debug-panel", { preset = "liquid_glass" })
	hg.layer("tide-island", { preset = "liquid_glass", mask_mode = "alpha", mask_threshold = 0.3 })
end

-- if hl.plugin.scrolloverview then
-- 	hl.config({
-- 		plugin = {
-- 			scrolloverview = {
-- 				gesture_distance = 300, -- how far is the "max" for the gesture
-- 				scale = 0.5, -- preferred overview scale
-- 				workspace_gap = 30,
-- 				layout = "vertical", -- vertical or horizontal
-- 				wallpaper = 0, -- 0: global only, 1: per-workspace only, 2: both
-- 				blur = false, -- blur only the main overview wallpaper
--
-- 				shadow = {
-- 					enabled = false,
-- 					range = 50,
-- 					render_power = 3,
-- 					color = 0xee1a1a1a,
-- 				},
-- 			},
-- 		},
-- 	})
-- end
--

if hl.plugin.dynamic_cursors then
	hl.config({
		plugin = {
			dynamic_cursors = {

				enabled = true,
				mode = "none",

				shake = {
					enabled = true,
					threshold = 4.0,

					base = 4.0,
					speed = 4.0,
					influence = 0.0,
					limit = 0.0,

					timeout = 2000,
					effects = false,
					ipc = false,
				},
			},
		},
	})
end
