vim.pack.add({ "https://github.com/saghen/blink.lib", "https://github.com/saghen/blink.cmp" })

require("blink.cmp").setup({
	fuzzy = { implementation = "lua" },
	completion = {
		documentation = {
			auto_show = true,
			window = { border = "solid", min_width = 50 },
			auto_show_delay_ms = 500,
		},
		menu = { min_width = 40, draw = { columns = { { "label" } } } },
	},
	keymap = { preset = "enter" },
})
