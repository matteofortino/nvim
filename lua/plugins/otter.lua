return {
    "jmbuhr/otter.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    opts = {
        lsp = {
            diagnostic_update_events = { "BufWritePost", "InsertLeave", "TextChanged" },
        },
        buffers = {
            set_filetype = true,
            write_to_disk = false,
        },
    },
    config = function(_, opts)
        local otter = require("otter")
        otter.setup(opts)

        -- Embedded languages to activate per host filetype.
        -- In HTML, html-lsp already handles HTML and <style> CSS, so otter only handles JS/TS.
        -- (PHP files don't need otter because intelephense already provides HTML, CSS, and JS LSP.)
        local ft_languages = {
            html = { "javascript", "typescript" },
        }

        local function has_otter(bufnr)
            return #vim.lsp.get_clients({ bufnr = bufnr, name = "otter-ls[" .. bufnr .. "]" }) > 0
        end

        local function try_activate(bufnr)
            if not vim.api.nvim_buf_is_valid(bufnr) or vim.api.nvim_get_current_buf() ~= bufnr then
                return false
            end
            local langs = ft_languages[vim.bo[bufnr].filetype]
            if not langs then
                return false
            end
            if has_otter(bufnr) then
                return true
            end
            otter.activate(langs, true, true)
            return has_otter(bufnr)
        end

        local group = vim.api.nvim_create_augroup("my.otter", { clear = true })

        -- Prevent servers like emmet or tailwindcss from attaching to hidden otter buffers:
        -- otter-ls forwards only the first completion response from an otter buffer, so a faster
        -- auxiliary server would shadow ts_ls / html / cssls completions.
        local detach_on_otter = {
            emmet_language_server = true,
            tailwindcss = true,
        }
        vim.api.nvim_create_autocmd("LspAttach", {
            group = group,
            callback = function(ev)
                local client = vim.lsp.get_client_by_id(ev.data.client_id)
                if not client or not detach_on_otter[client.name] then
                    return
                end
                if vim.api.nvim_buf_get_name(ev.buf):match("%.otter%.[^.]+$") then
                    vim.schedule(function()
                        if vim.api.nvim_buf_is_valid(ev.buf) then
                            vim.lsp.buf_detach_client(ev.buf, client.id)
                        end
                    end)
                end
            end,
        })

        vim.api.nvim_create_autocmd("FileType", {
            group = group,
            pattern = vim.tbl_keys(ft_languages),
            callback = function(ev)
                vim.schedule(function()
                    if not try_activate(ev.buf) and vim.api.nvim_buf_is_valid(ev.buf) then
                        -- If the file had no embedded blocks yet, activate once one is added.
                        vim.api.nvim_create_autocmd({ "InsertLeave", "BufWritePost" }, {
                            group = group,
                            buffer = ev.buf,
                            callback = function()
                                return try_activate(ev.buf)
                            end,
                        })
                    end
                end)
            end,
        })
    end,
}
