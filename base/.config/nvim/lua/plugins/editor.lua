return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>",  desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>",    desc = "Buffers" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
    },
    opts = {
      defaults = {
        borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
      },
    },
  },
  {
    "stevearc/oil.nvim",
    keys = {
      { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
    },
    opts = {
      view_options = { show_hidden = true },
    },
  },
  { "lewis6991/gitsigns.nvim", opts = {} },
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
  { "christoomey/vim-tmux-navigator" },
  {
    "nvim-lualine/lualine.nvim",
    opts = function()
      local forest_lualine = {
        normal = {
          a = { bg = "#74c69d", fg = "#132218", gui = "bold" },
          b = { bg = "#3a5243", fg = "#edf5f0" },
          c = { bg = "#1b2e22", fg = "#d8e2dc" },
        },
        insert  = { a = { bg = "#61afef", fg = "#132218", gui = "bold" } },
        visual  = { a = { bg = "#c678dd", fg = "#132218", gui = "bold" } },
        replace = { a = { bg = "#e06c75", fg = "#132218", gui = "bold" } },
        command = { a = { bg = "#e5c07b", fg = "#132218", gui = "bold" } },
        inactive = {
          a = { bg = "#132218", fg = "#3a5243" },
          b = { bg = "#132218", fg = "#3a5243" },
          c = { bg = "#132218", fg = "#3a5243" },
        },
      }
      return {
        options = {
          theme = forest_lualine,
          component_separators = "",
          section_separators = "",
        },
      }
    end,
  },
}
