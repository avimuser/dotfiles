vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

require("oil").setup({
	default_file_explorer = true,
	confirmation = { border = "solid" },
	view_options = { show_hidden = true },
})

vim.keymap.set("n", "-", vim.cmd.Oil)
