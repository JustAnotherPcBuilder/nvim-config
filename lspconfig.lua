require("nvchad.configs.lspconfig").defaults()

local servers ={ "clangd", "rust-analyzer" }-- { "html", "cssls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
