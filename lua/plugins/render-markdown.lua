require("render-markdown").setup({
	restart_highlighter = true,
	heading = {
		sign = true,
		icons = { "󰎤 ", "󰎧 ", "󰎪 ", "󰎭 ", "󰎱 ", "󰎳 " },
		width = "block",
		right_pad = 1,
		-- left_pad = 1,
		-- position = "inline",

		backgrounds = {
			"Headline1Bg",
			"Headline2Bg",
			"Headline3Bg",
			"Headline4Bg",
			"Headline5Bg",
			"Headline6Bg",
		},
	},
	code = {
		sign = false,
		width = "block",
		right_pad = 3,
	},
	bullet = { enabled = true },
	checkbox = {
		enabled = true,
		unchecked = { icon = " 󰄱 " },
		checked = { icon = " 󰱒 " },
	},
	anti_conceal = { ignore = { head_background = true } },
	html = {
		comment = {
			conceal = false,
		},
	},
})
