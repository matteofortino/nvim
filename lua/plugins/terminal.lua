return {
	"akinsho/toggleterm.nvim",
	version = "*",
	opts = { --[[ things you want to change go here]]
	},

	config = function()
		vim.keymap.set("n", "<C-t>", ":ToggleTerminal<CR>", { desc = "Toggle terminal" })
	end,
}
