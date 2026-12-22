vim.g.mapleader = " "
vim.keymap.set("i", "jk", "<Esc>", { desc = "Go to normal mode" })
vim.keymap.set("n", "<C-n>", ":Oil<CR>", { desc = "Open file explorer" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "<leader>p", ":Bufferin<CR>", { desc = "Show active buffers" })

vim.keymap.set("n", "{", "{zz")
vim.keymap.set("n", "}", "}zz")

-- Lettere accentate
vim.keymap.set("i", ";;a", "à")
vim.keymap.set("i", ";;e", "è")
vim.keymap.set("i", ";;i", "ì")
vim.keymap.set("i", ";;o", "ò")
vim.keymap.set("i", ";;u", "ù")

vim.keymap.set("i", ";;A", "À")
vim.keymap.set("i", ";;E", "È")
vim.keymap.set("i", ";;I", "Ì")
vim.keymap.set("i", ";;O", "Ò")
vim.keymap.set("i", ";;U", "Ù")

-- clear multiple cursors
vim.keymap.set("n", "<leader>cm", function()
    local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
    vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear multicursors" })
