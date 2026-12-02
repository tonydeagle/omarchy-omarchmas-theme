-- Omarchmas — Hearth Amber Gold -> Warm Balsam Pine borders,
-- gentle cabin rounding, subtle fireplace glow shadow, and frosted window blur.

local active_border_color = { colors = { "rgba(e5a147ee)", "rgba(6fa166ee)" }, angle = 45 }
local inactive_border_color = "rgba(354238aa)"
local active_shadow_color = "rgba(e5a14733)"
local inactive_shadow_color = "rgba(10151288)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    rounding = 6,
    rounding_power = 3,

    shadow = {
      enabled = true,
      range = 10,
      render_power = 3,
      color = active_shadow_color,
      color_inactive = inactive_shadow_color,
    },

    blur = {
      enabled = true,
      size = 4,
      passes = 2,
      new_optimizations = true,
      xray = false,
      contrast = 1.0,
      brightness = 0.85,
      noise = 0.01,
      vibrancy = 0.25,
      vibrancy_darkness = 0.25,
      popups = true,
      special = true,
    },
  },
})

-- Subtle frosted hearth blur behind translucent Omarchy Shell surfaces
hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis)$" },
  blur = true,
  ignore_alpha = 0.25,
})

-- Slow, gentle firelight shimmer along the Gold -> Balsam Pine active border
hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "linear", style = "loop" })
