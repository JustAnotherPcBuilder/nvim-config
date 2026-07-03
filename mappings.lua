require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "J", "L")
map("n", "K", "H")
map("n", "H", "0", {desc = "Move to Beginning of line"})
map("n", "L", "$", {desc = "Move to End of line"})

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
