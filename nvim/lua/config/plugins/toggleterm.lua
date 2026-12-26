return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 15,
        direction = "horizontal",
        shade_terminals = true,
      })

      vim.keymap.set({ "n", "t" }, "<leader>e", "<cmd>ToggleTerm<CR>", { desc = "Toggle Terminal" })

      local Terminal = require("toggleterm.terminal").Terminal
      local pico_serial = Terminal:new({
        cmd = "picocom -q --imap lfcrlf -b 115200 /dev/ttyACM0",
        hidden = true,
        direction = "float",
        close_on_exit = true,
        float_opts = {
          border = "curved",
          title = " Pico Serial Monitor ",
        },
        on_open = function(term)
          vim.cmd("startinsert!")
          vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<Esc>", "<cmd>close<CR>", { noremap = true, silent = true })
        end,
      })
      vim.keymap.set("n", "<leader>sm", function()
        pico_serial:toggle()
      end, { desc = "Toggle Pico Serial Monitor" })
    end,
  },
}
