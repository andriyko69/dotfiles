return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local langs = {
        "python", "typescript", "tsx", "javascript",
        "go", "gomod", "gowork", "rust", "c",
        "lua", "json", "yaml", "toml", "bash", "markdown",
      }
      require("nvim-treesitter").install(langs)

      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
