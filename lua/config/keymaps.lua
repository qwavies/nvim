-- -----------------------
-- Different key mappings
-- -----------------------

vim.g.mapleader = " "

-- Telescope mappings
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fr", "<cmd>Telescope lsp_references<CR>", { desc = "Telescope find references - LSP" })
vim.keymap.set("n", "<leader>fd", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Telescope find document symbols - LSP" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fw", "<cmd>Telescope buffers<CR>", { desc = "Telescope find buffer" })
vim.keymap.set("n", "<leader>fe", "<cmd>Telescope diagnostics<CR>", { desc = "Telescope find errors - LSP" })
vim.keymap.set("n", "<leader>fn", "<cmd>Telescope notify<CR>", { desc = "Telescope browse notifications" })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Telescope browse help menu (:h)" })
vim.keymap.set("n", "<leader>gs", "<cmd>Telescope git_status<CR>", { desc = "Telescope view git status" })

-- Open Yazi
vim.keymap.set("n", "<leader>n", "<cmd>Yazi<CR>", { desc = "Open Yazi file manager" })

-- Open Undotree
vim.keymap.set("n", "<leader>u", "<cmd>Undotree<CR>", { desc = "Open Undotree" })

-- Update all plugins with vim.pack
vim.keymap.set("n", "\\", function()
  vim.notify("Checking for updates...")
  vim.pack.update()
  require("nvim-treesitter").update()
end, { desc = "Update all plugins with vim.pack" })

-- Open Mason LSP manager
vim.keymap.set("n", "|", "<cmd>Mason<CR>", { desc = "Opens Mason LSP manager" })

-- Show documentation
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP hover documentation" })

-- Restart neovim
vim.keymap.set("n", "<leader>rr", "<cmd>restart<CR>", { desc = "Restart neovim" })

-- Show LSP diagnostic
vim.keymap.set("n", "<C-k>", vim.diagnostic.open_float, { desc = "Show LSP diagnostic (float)" })

-- Toggle LSP inlay hints
vim.keymap.set("n", "<leader>l", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle LSP inlay hints" })

-- move chunks of text up/down within the file
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "move text down by chunk" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "move text up by chunk" })

-- go to definition using LSP
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition using LSP" })

-- go to next buffer with tab
vim.keymap.set("n", "<Tab>", "<cmd>bnext<CR>", { desc = "move to next buffer" })

-- clear highlights/search
vim.keymap.set("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "clear search highlights" })

-- escape to get rid of documentation and highlights
vim.keymap.set("n", "<Esc>", function()
  vim.cmd.nohlsearch()

  for _, window in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_config(window).relative ~= "" then
      vim.api.nvim_win_close(window, false)
    end
  end
end, { desc = "clear floating windows and search highlights" })

-- comment line/selection
vim.keymap.set("n", "<leader>/", "gcc", { remap = true, desc = "comment out line" })
vim.keymap.set("v", "<leader>/", "gc", { remap = true, desc = "comment out selection" })

-- up arrow to go to previous command
vim.keymap.set("n", "<Up>", ":<Up>", { noremap = true, desc = "Show previous command" })

-- move down/up the page and recentre the cursor to the middle of the screen
-- same with search terms, and paragraph
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "page down" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "page up" })
vim.keymap.set("n", "n", "nzzzv", { desc = "go to next occurrence" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "go to previous occurrence" })
vim.keymap.set("n", "}", "}zz", { desc = "jump backwards by paragraph" })
vim.keymap.set("n", "{", "{zz", { desc = "jump forwards by paragraph" })

-- <leader>p to paste without overwriting current buffer
vim.keymap.set("x", "<leader>p", "\"_dP", { desc = "paste without overwriting current buffer" })

-- replaces the currently selected word in the entire file
vim.keymap.set(
  "n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
  { desc = "replace selected word in the entire file" }
)

-- disables capital D
vim.keymap.set("n", "D", "<nop>", { desc = "" })

-- disables the wretched Q
vim.keymap.set("n", "Q", "<nop>", { desc = "" })
