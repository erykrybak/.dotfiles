-- Options must be set BEFORE loading lazy.nvim
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.laststatus = 3

vim.opt.signcolumn = "yes"
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 250
vim.opt.scrolloff = 8

require("config.lazy")

vim.keymap.set("n", "<space>xx", "<cmd>source %<CR>", { desc = "Source Current File" })
vim.keymap.set("n", "<space>x", ":.lua<CR>", { desc = "Execute Lua Line" })
vim.keymap.set("v", "<space>x", ":lua<CR>", { desc = "Execute Lua Selection" })

vim.keymap.set("n", "<C-Left>", "<C-w>h", {})
vim.keymap.set("n", "<C-Down>", "<C-w>j", {})
vim.keymap.set("n", "<C-Up>", "<C-w>k", {})
vim.keymap.set("n", "<C-Right>", "<C-w>l", {})

vim.keymap.set("n", "<leader>pb", "<cmd>!pio run<CR>", { desc = "PlatformIO Build" })
vim.keymap.set("n", "<leader>pf", "<cmd>!pio run -t upload<CR>", { desc = "PlatformIO Flash/Upload" })
vim.keymap.set("n", "<leader>pc", "<cmd>!pio run -t clean<CR>", { desc = "PlatformIO Clean" })

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})
