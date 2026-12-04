vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
})

vim.lsp.enable("stylua")

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},

			workspace = {
				library = {
					vim.env.VIMRUNTIME,
					vim.api.nvim_get_runtime_file("", true),
				},
				checkThirdParty = false,
			},

			telemetry = {
				enable = false,
			},
		},
	},
})

vim.diagnostic.config({
	signs = false,
})
vim.lsp.enable("lua_ls")
vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format)
vim.keymap.set("n", "K", function()
	vim.lsp.buf.hover({
		border = "solid",
		max_width = 80,
		max_height = 40,
		width = 50,
	})
end, { desc = "LSP Hover Documentation" })
