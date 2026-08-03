local tab_size = 2

vim.opt_local.shiftwidth = tab_size
vim.opt_local.tabstop = tab_size

vim.opt_local.wrap = false

vim.keymap.set("n", "<leader>h", "<cmd>Markview toggle<CR>", { buf = 0, desc = "Toggles markview"})
vim.keymap.set("n", "<leader>l", "<cmd>Markview splitToggle<CR>", { buf = 0, desc = "Toggles markview split"})
