-- ~/.config/nvim/lua/plugins/treesitter.lua

local ensure_installed = {
    "lua",
    "vim",
    "vimdoc",
    "bash",
    "html",
    "css",
    "javascript",
    "typescript",
    "tsx",
    "php",
    "php_only",
    "json",
    "yaml",
    "markdown",
    "markdown_inline",
    "latex",
    "python",
    "go",
    "rust",
    "comment",
    "regex",
}

-- VimTeX handles its own syntax and indentation for LaTeX buffers.
local skip_ft = {
    tex = true,
    plaintex = true,
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local ts = require("nvim-treesitter")
            ts.setup()

            -- Install any parsers from ensure_installed that aren't installed yet.
            local installed = {}
            for _, lang in ipairs(ts.get_installed("parsers")) do
                installed[lang] = true
            end
            local missing = vim.tbl_filter(function(lang)
                return not installed[lang]
            end, ensure_installed)
            if #missing > 0 then
                ts.install(missing)
            end

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("my.treesitter", { clear = true }),
                callback = function(ev)
                    local ft = vim.bo[ev.buf].filetype
                    if ft == "" or skip_ft[ft] then
                        return
                    end
                    if pcall(vim.treesitter.start, ev.buf) then
                        vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
}
