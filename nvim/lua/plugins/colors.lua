vim.pack.add({ "https://github.com/savq/melange-nvim" })

-- require("everforest").setup({
-- 	background = "hard",
-- 	on_highlights = function(hl, palette)
-- 		hl.BlinkCmpDoc = { bg = palette.bg3 }
-- 		hl.BlinkCmpDocBorder = { bg = palette.bg3, fg = palette.bg3 }
-- 		hl.BlinkCmpDocSeparator = { bg = palette.bg3 }
-- 		hl.TelescopeNormal = { bg = palette.bg1 }
-- 		hl.TelescopeBorder = { bg = palette.bg1, fg = palette.bg1 }
-- 
-- 		hl.TelescopePromptNormal = { bg = palette.bg2 }
-- 		hl.TelescopePromptTitle = { bg = palette.yellow }
-- 		hl.TelescopePromptBorder = { bg = palette.bg2, fg = palette.bg2 }
-- 		hl.TelescopePromptCounter = { fg = palette.yellow }
-- 
-- 		hl.TelescopePreviewNormal = { bg = palette.bg3 }
-- 		hl.TelescopePreviewTitle = { bg = palette.green }
-- 		hl.TelescopePreviewBorder = { bg = palette.bg3, fg = palette.bg3 }
-- 
-- 		hl.TelescopeSelection = { bg = palette.bg_green, fg = palette.green, bold = true }
-- 	end,
-- })

vim.cmd([[colorscheme melange]])
