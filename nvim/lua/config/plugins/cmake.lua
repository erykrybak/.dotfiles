return {
  "Civitasv/cmake-tools.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  lazy = true,
  event = "BufRead",
  opts = {
    cmake_command = "cmake",
    cmake_regenerate_on_save = false,
    cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
    cmake_build_directory = "build",
  },
  keys = {
    -- Generowanie bazy (CMakeGenerate) zostawiamy pluginowi, bo działa w tle i łączy się z clangd
    { "<leader>cg", "<cmd>CMakeGenerate<CR>", desc = "CMake Generate" },

    -- Budowanie, uruchamianie i czyszczenie to teraz czyste polecenia terminala!
    { "<leader>cb", "<cmd>!cmake --build build<CR>", desc = "CMake Build" },
    { "<leader>cr", "<cmd>!./build/app<CR>", desc = "CMake Run" },
    { "<leader>cx", "<cmd>!rm -rf build<CR>", desc = "CMake Clean" },
  },
}
