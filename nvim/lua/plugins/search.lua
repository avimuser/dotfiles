vim.pack.add({ "https://github.com/nvim-telescope/telescope.nvim", "https://github.com/nvim-lua/plenary.nvim" })

require("telescope").setup({
	pickers = {
		find_files = {
			previewer = false,
			layout_config = {
				width = 0.5,
			},
		},
	},
	defaults = {
		selection_caret = "▌ ",
		sorting_strategy = "ascending",
		layout_config = {
			prompt_position = "top",
			preview_width = 0.5,
		},
		mappings = {
			i = {
				["<Esc>"] = require("telescope.actions").close,
			},
		},
	},
})

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
