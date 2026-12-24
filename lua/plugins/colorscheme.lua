-- return {
--     "oxfist/night-owl.nvim",
--     lazy = false, -- make sure we load this during startup if it is your main colorscheme
--     priority = 1000, -- make sure to load this before all the other start plugins
--     config = function()
--         -- load the colorscheme here
--         require("night-owl").setup()
--         vim.cmd.colorscheme("night-owl")
--     end,
-- }
return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	opts = {},
	config = function()
		require("catppuccin").setup({
			transparent_background = true,
			float = {
				transparent = true,
				solid = false,
			},
			custom_highlights = function(colors)
				return {
					NormalFloat = { bg = "NONE" },
					FloatBorder = { fg = colors.lavender, bg = "NONE" },
					FloatTitle = { fg = colors.lavender, bg = "NONE" },
				}
			end,
		})
		vim.cmd("colorscheme catppuccin-mocha")
	end,
}
-- return {
-- 	"folke/tokyonight.nvim",
-- 	lazy = false,
-- 	priority = 1000,
-- 	opts = {},
-- 	config = function()
-- 		vim.cmd("colorscheme tokyonight-night")
-- 	end,
-- }
