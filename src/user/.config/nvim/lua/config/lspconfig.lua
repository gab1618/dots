local servers = { "lua_ls", "html", "cssls", "rust_analyzer", "ts_ls", "svelte", "elixirls", "astro", "texlab", "gopls" }
vim.lsp.enable(servers)

local capabilities = require('blink.cmp').get_lsp_capabilities()

for _, server in pairs(servers)  do
  vim.lsp.config(server, { capabilities = capabilities })
end

vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, { desc = "LSP code action" })
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format" })
vim.keymap.set("n", "<leader>ld", vim.diagnostic.setloclist, { desc = "See diagnostic list" })
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.references, { desc = "See references" })
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set("n", "gd", vim.lsp.buf.declaration, { desc = "Go to declaration" })
vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
