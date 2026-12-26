return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "williamboman/mason.nvim",
      "jay-babu/mason-nvim-dap.nvim",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- Konfiguracja UI (okienka ze zmiennymi, stosem, watch, itp.)
      dapui.setup()

      -- Automatyczne otwieranie/zamykanie UI po odpaleniu/zatrzymaniu debuggera
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- Integracja z Masonem do automatycznego pobrania debuggera C++ (codelldb)
      require("mason-nvim-dap").setup({
        ensure_installed = { "codelldb" },
        automatic_installation = true,
        handlers = {}, -- Pozwala Masonowi automatycznie spiąć adaptery
      })

      -- Skróty klawiszowe (wzorowane 1:1 na Visual Studio)
      vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "DAP: Toggle Breakpoint" })
      vim.keymap.set("n", "<leader>B", function()
        dap.set_breakpoint(vim.fn.input("Condition: "))
      end, { desc = "DAP: Conditional Breakpoint" })

      vim.keymap.set("n", "<F5>", dap.continue, { desc = "DAP: Start/Continue" })
      vim.keymap.set("n", "<F10>", dap.step_over, { desc = "DAP: Step Over" })
      vim.keymap.set("n", "<F11>", dap.step_into, { desc = "DAP: Step Into" })
      vim.keymap.set("n", "<F12>", dap.step_out, { desc = "DAP: Step Out" })
    end,
  },
}
