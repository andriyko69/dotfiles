return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = { preset = "enter" }, -- Enter confirms, Tab/S-Tab cycles snippets
      appearance = { nerd_font_variant = "mono" },
      completion = {
        menu = {
          auto_show = false,
          border = "single",
        },
        documentation = {
          auto_show = false,
          window = { border = "single" },
        },
      },
      signature = {
        enabled = true,
        window = { border = "single" },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
  },
}
