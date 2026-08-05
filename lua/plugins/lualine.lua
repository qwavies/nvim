vim.pack.add({
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})


local override = {}
if require("config.colorscheme").is_toggled() then
  override = require("config.colorscheme").get_lualine_colorscheme()
end

local theme = vim.tbl_deep_extend(
  "force",
  require("lualine.themes.auto"),
  override
)

require("lualine").setup({
  options = {
    icons_enabled = true,
    theme = theme,
    component_separators = { left = "", right = ""},
    section_separators = { left = "", right = ""},
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    always_show_tabline = false,
    globalstatus = true,
    refresh = {
      statusline = 1000,
      tabline = 1000,
      winbar = 1000,
      refresh_time = 16, -- ~60fps
      events = {
        "WinEnter",
        "BufEnter",
        "BufWritePost",
        "SessionLoadPost",
        "FileChangedShellPost",
        "VimResized",
        "Filetype",
        "CursorMoved",
        "CursorMovedI",
        "ModeChanged",
        "RecordingEnter",
        "RecordingLeave",
      },
    }
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = {
      "branch",
      "diff",
      -- "diagnostics"
    },
    lualine_c = {},
    -- lualine_c = {"filename"},
    lualine_x = {
      -- NOTE: Add partial commands here
      function() -- function to show recording macro
        local recording = vim.fn.reg_recording()
        if recording ~= "" then
          return "recording @" .. recording
        end
        return ""
      end,
      {
        "diagnostics",
        symbols = { error = " ", warn = " ", info = " ", hint = " " },
        update_in_insert = true,
      },
      "lsp_status",
    },
    -- lualine_y = {"progress"},
    lualine_y = {"filename"},
    lualine_z = {{"location", icon = ""}},
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {}
})
