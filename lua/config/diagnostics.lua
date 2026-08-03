vim.diagnostic.config({
  signs = false, -- removes sign column
  severity_sort = true,

  float = { -- for checking with vim.diagnostic.open_float (bound to <C-k>)
    border = nil,
    source = true,
  },

  virtual_text = {
    prefix = function(diagnostic)
      local icons = {
        [vim.diagnostic.severity.ERROR] = " ",
        [vim.diagnostic.severity.WARN] = " ",
        [vim.diagnostic.severity.HINT] = "󰌵",
        [vim.diagnostic.severity.INFO] = " ",
      }
      return icons[diagnostic.severity] or "●"
    end,

    spacing = 2,
    source = false,
    virt_text_pos = "eol",
  },
})
