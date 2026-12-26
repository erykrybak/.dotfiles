return {
  "stevearc/conform.nvim",
  version = "*",
  dependencies = { "mason-org/mason.nvim" },
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    formatters = {
      prettier = {
        prepend_args = { "--tab-width", "4" },
      },
      shfmt = {
        prepend_args = { "-i", "4" },
      },
      stylua = {
        prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" },
      },
    },

    format_on_save = {
      timeout_ms = 1000,
      lsp_format = "fallback",
    },

    formatters_by_ft = {
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      svelte = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
      graphql = { "prettier" },
      vue = { "prettier" },
      lua = { "stylua" },
      python = { "ruff_organize_imports", "ruff_format" },
      c = { "clang_format" },
      cpp = { "clang_format" },
      bash = { "shfmt" },
      sh = { "shfmt" },
    },
  },
  keys = {
    {
      "<leader>gf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = "",
      desc = "Format buffer",
    },
  },
}
