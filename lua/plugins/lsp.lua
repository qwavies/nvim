vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/folke/lazydev.nvim",
})

local autoinstalled_servers = {
  -- NOTE: add new servers here.
  -- Will be installed automatically

  -- lua
  "lua_ls",

  -- python
  "pyright",

  -- c, c++
  "clangd",

  -- rust
  "rust_analyzer",

  -- java
  -- "jdtls",

  -- javascript/typescript
  "ts_ls",

  -- html
  "html",

  -- css
  "cssls",
  -- "tailwindcss"

  -- bash
  "bashls",

  -- markdown
  "marksman",

  -- json
  "jsonls",

  -- toml
  "taplo",

  -- yaml
  "yamlls",

  -- docker
  -- "dockerls",

  -- cmake
  -- "cmake",
}

-- helper function for inlay hints
local on_attach = function(client, bufnr)
  if client.server_capabilities.inlayHintProvider then
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
  end
end

require("mason").setup({
  ui = {
    icons = {
      package_installed = "●",
      package_pending = "●",
      package_uninstalled = "○",
    }
  }
})

require("mason-lspconfig").setup({
  ensure_installed = autoinstalled_servers,
  automatic_installation = true,
  handlers = {
    -- Default handler - applies to all servers
    function(server_name)
      require("lspconfig")[server_name].setup({
        on_attach = on_attach,
      })
    end,
  },
})

require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
  },
})
