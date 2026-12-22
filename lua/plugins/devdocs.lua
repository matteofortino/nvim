return {
    "luckasRanarison/nvim-devdocs",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope.nvim",
        "nvim-treesitter/nvim-treesitter",
    },
    opts = {
        -- Automatically install C documentation if missing
        ensure_installed = { "c" },
        -- Open documentation in a floating window (options: "normal" or "float")
        previewer_cmd = "glow", -- optional: renders prettier Markdown if glow is installed via brew
        picker_cmd = true,
        float_win = {
            relative = "editor",
            height = 35,
            width = 110,
            border = "rounded",
        },
    },
}
