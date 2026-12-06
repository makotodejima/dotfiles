vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
}, { confirm = false })

-- uncomment to see logs under .cache/
-- vim.lsp.set_log_level("debug")
local opt = { noremap = true, silent = false }
vim.keymap.set("n", "gd", ":lua vim.lsp.buf.definition()<CR>", opt)
vim.keymap.set("n", "K", ":lua vim.lsp.buf.signature_help()<CR>", opt)
vim.keymap.set("n", "grc", ":lua vim.lsp.buf.code_action({ context = { only = {'source'} } })<CR>", opt)
vim.keymap.set("n", "gh", ":lua vim.lsp.buf.hover()<CR>", opt)
vim.keymap.set("n", "<leader>e", ":lua vim.diagnostic.open_float()<CR>", opt)
vim.keymap.set("n", "[d", ":lua vim.diagnostic.jump({ count = -1 })<CR>", opt)
vim.keymap.set("n", "]d", ":lua vim.diagnostic.jump({ count = 1 })<CR>", opt)

local function on_attach(client)
  client.server_capabilities.documentFormattingProvider = false
end

-- Typos
vim.lsp.config("typos_lsp", {
  on_attach = on_attach,
  init_options = {
    diagnosticSeverity = "Hint",
  },
})

-- Lua
vim.lsp.config("lua_ls", {
  on_attach = on_attach,
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = "Disable",
      },
      telemetry = { enable = false },
    },
  },
})

-- Swift: format with conform (swift format), not sourcekit-lsp
vim.lsp.config("sourcekit", {
  on_attach = on_attach,
})

-- Rust: format with conform (rustfmt), not rust-analyzer.
-- Chain nvim-lspconfig's own on_attach so :LspCargoReload keeps working.
local rust_default_on_attach = vim.lsp.config.rust_analyzer.on_attach
vim.lsp.config("rust_analyzer", {
  on_attach = function(client, bufnr)
    if rust_default_on_attach then
      rust_default_on_attach(client, bufnr)
    end
    on_attach(client)
  end,
})

vim.lsp.enable({
  "astro",
  "bashls",
  "cssls",
  "eslint",
  "gopls",
  "html",
  "lua_ls",
  "postgres_lsp",
  "rust_analyzer",
  "sourcekit",
  -- "tailwindcss",
  "terraformls",
  "tsc",
  "typos_lsp",
  "ty",
})
