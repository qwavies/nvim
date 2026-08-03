vim.pack.add({"https://github.com/saghen/blink.indent"})

require("blink.indent").setup({
  mappings = {
    border = "none",
  },

  static = {
    enabled = true,
    char = "▎",
  },

  scope = {
    enabled = true,
    char = "▎",
    indent_at_cursor = true,
    highlights = { "BlinkIndentScope" },
    underline = {
      enabled = true,
      highlights = { "BlinkIndentUnderline" },
    }
  },
})
