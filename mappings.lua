require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "J", "5j")
map("n", "K", "5k")
map("n", "H", "0", {desc = "Move to Beginning of line"})
map("n", "L", "$", {desc = "Move to End of line"})
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map("n", "<leader>v", "<C-w>v", {desc = "Split Window Vertically"})
map("n", "<leader>s", "<C-w>s", {desc = "Split Window Horizontally"})
map("n", "<leader>q", "<cmd>close<CR>", {desc = "Close Currently Opened Window"})
map("n", "<leader>=", "<C-w>=", {desc = "Equalizes Window Length and Height"})
map("n", "<C-_>", "gcc", {remap = true})
map("i", "<C-_>", "<ESC>gcc", {remap = true})
map("n", "<leader>>", "5<C-w>>", {desc = "Widden Current Window"})
map("n", "<leader><", "5<C-w><", {desc = "Narrow Current Window"})

vim.keymap.del("n", "<M-v>")
vim.keymap.del("n", "<M-h>")
vim.keymap.del("n", "<leader>h")
