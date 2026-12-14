local theme = require("colors")

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,

        border_size = 2,

	col = {
	    active_border = {
		colors = {
		   theme.primary,
		   theme.secondary
		},
		angle = 45
	    },

	    inactive_border = theme.border,
	},

        resize_on_border = true,

        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 12,
        rounding_power = 2,

        active_opacity = 0.85,
        inactive_opacity = 0.85,

        shadow = {
            enabled = true,
            range = 16,
            render_power = 3,
            color = 0xee1a1a1a,
        },

        blur = {
            enabled = true,
            size = 4,
            passes = 4,
	    popups = true,
	    popups_ignorealpha = 0.2,
            vibrancy = 0.1696,

	    ignore_opacity = true,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    scrolling = {
        fullscreen_on_one_column = true,
    },

    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },
})

hl.layer_rule({
    match = { namespace = "bar" },
    blur_popups = true,
    ignore_alpha = 0.2,
})
