return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    cmd = "Telescope",
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find Files" },
        { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
        { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Lsp symbols" },
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup({})
        pcall(telescope.load_extension, "fzf")
    end,
}
