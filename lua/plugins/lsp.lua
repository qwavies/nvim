vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/folke/lazydev.nvim",
})

local autoinstalled_servers = {
  "lua_ls", -- lua
  "pyright", -- python
  "clangd", -- c, c++
  -- "cmake", -- cmake
  "rust_analyzer", -- rust
  -- "jdtls", -- java
  "ts_ls", -- javascript/typescript
  "html", -- html
  "cssls", -- css
  -- "tailwindcss"
  "bashls", -- bash
  "marksman", -- markdown
  "jsonls", -- json
  "taplo", -- toml
  "yamlls", -- yaml
  -- "dockerls", -- docker
}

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
})

require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
  },
})
