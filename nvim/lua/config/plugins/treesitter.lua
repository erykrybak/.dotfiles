return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local parsers = {
        "bash", "c", "cpp", "css", "csv", "dockerfile", "html", "ini",
        "javascript", "json", "lua", "markdown", "markdown_inline", "php",
        "python", "query", "sql", "toml", "tsx", "typescript", "vim",
        "vimdoc", "vue", "xml", "yaml",
      }

      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        configs.setup({
          ensure_installed = parsers,
          highlight = { enable = true },
          indent = { enable = true },
        })
        return
      end

      local ts_config = require("nvim-treesitter.config")
      local installed = ts_config.get_installed()
      local to_install = vim.iter(parsers)
        :filter(function(p)
          return not vim.tbl_contains(installed, p)
        end)
        :totable()

      if #to_install > 0 then
        require("nvim-treesitter").install(to_install)
      end

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local max_filesize = 100 * 1024
          local ok_stat, stats = pcall((vim.uv or vim.loop).fs_stat, vim.api.nvim_buf_get_name(args.buf))
          if ok_stat and stats and stats.size > max_filesize then
            return
          end
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
