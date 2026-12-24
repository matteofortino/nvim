return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
	},
	opts = {
		-- Keep Neovim's native cmdline, messages (ui2), and popupmenu untouched
		cmdline = { enabled = false },
		messages = { enabled = false },
		popupmenu = { enabled = false },
		notify = { enabled = false },
		lsp = {
			progress = { enabled = false },
			message = { enabled = false },
			-- blink.cmp already provides signature help
			signature = { enabled = false },
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
			},
			hover = {
				enabled = true,
				silent = false,
				opts = {
					border = {
						style = "rounded",
						padding = { 0, 1 },
					},
				},
			},
		},
		presets = {
			bottom_search = false,
			command_palette = false,
			long_message_to_split = false,
			inc_rename = false,
			lsp_doc_border = true,
		},
		views = {
			hover = {
				border = {
					style = "rounded",
					padding = { 0, 1 },
				},
				position = { row = 2, col = 2 },
				size = {
					max_width = 90,
					max_height = 25,
				},
				win_options = {
					winblend = 0,
					winhighlight = {
						Normal = "NormalFloat",
						FloatBorder = "FloatBorder",
					},
				},
			},
		},
	},
	keys = {
		{
			"<c-f>",
			function()
				if not require("noice.lsp").scroll(4) then
					return "<c-f>"
				end
			end,
			silent = true,
			expr = true,
			desc = "Scroll Hover Forward",
			mode = { "i", "n", "s" },
		},
		{
			"<c-b>",
			function()
				if not require("noice.lsp").scroll(-4) then
					return "<c-b>"
				end
			end,
			silent = true,
			expr = true,
			desc = "Scroll Hover Backward",
			mode = { "i", "n", "s" },
		},
	},
}
