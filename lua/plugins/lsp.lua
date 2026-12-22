return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
    },

    config = function()
        -- inline errors
        vim.diagnostic.config({
            virtual_text = { prefix = "●", spacing = 2 },
            signs = true,
            underline = true,
            --update_in_insert = true, -- Real-time errors as you type
            severity_sort = true,
        })

        require("mason").setup({})
        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "clangd",
                "basedpyright",
                "emmet_language_server",
                "html",
                "cssls",
                "ts_ls",
                "intelephense",
            },
        })

        -- Let otter.nvim + ts_ls handle JS inside <script> tags while keeping
        -- html-lsp for HTML and embedded <style> CSS.
        vim.lsp.config("html", {
            init_options = {
                embeddedLanguages = {
                    css = true,
                    javascript = false,
                },
            },
        })

        vim.lsp.config("basedpyright", {
            settings = {
                basedpyright = {
                    analysis = {
                        typeCheckingMode = "off",
                        diagnosticSeverityOverrides = {
                            reportAny = "none",
                            reportUnknownMemberType = "none",
                            reportUnknownVariableType = "none",
                            reportUnknownArgumentType = "none",
                            reportAttributeAccessIssue = "none",
                        },
                    },
                },
            },
        })

        -- Override the default settings provided by nvim-lspconfig
        vim.lsp.config("emmet_language_server", {
            filetypes = {
                "css",
                "html",
                "javascript",
                "javascriptreact",
                "less",
                "php",
                "sass",
                "scss",
                "pug",
                "typescriptreact",
            },
            init_options = {
                showExpandedAbbreviation = "always",
                showAbbreviationSuggestions = true,
                showSuggestionsAsSnippets = false,
            },
        })

        -- mason-lspconfig automatically enables all installed Mason servers via vim.lsp.enable().

        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("my.lsp", {}),
            callback = function(ev)
                local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

                -- Use the language server for definition lookup across the project.
                if client:supports_method("textDocument/definition") then
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
                        buffer = ev.buf,
                        desc = "LSP: Go to definition",
                    })
                end

                -- Show available LSP docs in a readable Markdown float.
                if client:supports_method("textDocument/hover") then
                    vim.keymap.set("n", "K", function()
                        vim.lsp.buf.hover({
                            border = "rounded",
                            max_width = 100,
                            max_height = 35,
                            wrap = true,
                            focusable = true,
                            title = " Documentation ",
                            title_pos = "center",
                        })
                    end, { buffer = ev.buf, desc = "LSP: Show documentation" })
                end

                -- Auto-format ("lint") on save.
                -- Usually not needed if server supports "textDocument/willSaveWaitUntil".
                if
                    not client:supports_method("textDocument/willSaveWaitUntil")
                    and client:supports_method("textDocument/formatting")
                then
                    vim.api.nvim_create_autocmd("BufWritePre", {
                        group = vim.api.nvim_create_augroup("my.lsp", { clear = false }),
                        buffer = ev.buf,
                        callback = function()
                            vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
                        end,
                    })
                end
            end,
        })
    end,
}
