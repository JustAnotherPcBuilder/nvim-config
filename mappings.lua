require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

--Default Shortcuts from NVCHAD config
map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

--Window Management Shortcuts
map("n", "<leader>v", "<C-w>v", {desc = "Split Window Vertically"})
map("n", "<leader>s", "<C-w>s", {desc = "Split Window Horizontally"})
map("n", "<leader>q", "<cmd>close<CR>", {desc = "Close Currently Opened Window"})
map("n", "<leader>=", "<C-w>=", {desc = "Equalizes Window Length and Height"})
map("n", "<leader>>", "5<C-w>>", {desc = "Widden Current Window"})
map("n", "<leader><", "5<C-w><", {desc = "Narrow Current Window"})

map("n", "<CR>", "o<ESC>", {desc = "Add New Line Under Current Line"})
map("n", "<BS>", "hx", {desc = "Functions as normal Backspace on normal mode"})

--CTRL-/ comment line
map("n", "<C-_>", "gcc", {remap = true})
map("i", "<C-_>", "<ESC>gcc", {remap = true})

--Uppercase Current Word
map("n", "<leader>uu", "guiw", { desc = "Lowercase current word" })
map("n", "<leader>uU", "gUiw", { desc = "Uppercase current word" })
map("n", "<leader>ul", "guu$", { desc = "Lowercase entire line" })
map("n", "<leader>uL", "gUU$", { desc = "Uppercase entire line" })
map("n", "<leader>iw", "g~iw", { desc = "Toggle case of word"})
map("n", "<leader>il", "g~~$", { desc = "Toggle case of line" })

vim.keymap.set("i", "<C-u>", "<C-g>u<C-u>")
vim.keymap.set("i", "<C-w>", "<C-g>u<C-w>")

--Remove unnecessary Terminal Shortcuts; Only Use Alt-i for terminal usage
vim.keymap.del("n", "<M-v>")
vim.keymap.del("n", "<M-h>")
vim.keymap.del("n", "<leader>h")
