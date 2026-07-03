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
map("n", "<leader>=", "<C-w>=", {desc = "Equalizes Window Length and Height"})

vim.keymap.del("n", "<M-v>")
vim.keymap.del("n", "<M-h>")
vim.keymap.del("n", "<leader>v")
vim.keymap.del("n", "<leader>h")
