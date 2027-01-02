vim.opt_local.wrap = true

vim.keymap.set("n", "<leader>h", "<cmd>Markview toggle<CR>", { buf = 0, desc = "Toggles markview"})
vim.keymap.set("n", "<leader>l", "<cmd>Markview splitToggle<CR>", { buf = 0, desc = "Toggles markview split"})
