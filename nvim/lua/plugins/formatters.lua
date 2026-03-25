return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {}, -- C, C++, Objective-C
        sourcekit = {}, -- Swift
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        prettier = {
          append_args = {
            "--arrow-parens",
            "always",
            "--bracket-spacing",
            "true",
            "--end-of-line",
            "lf",
            "--print-width",
            "80",
            "--semi",
            "true",
            "--single-quote",
            "false",
            "--tab-width",
            "2",
            "--trailing-comma",
            "es5",
          },
        },
      },
    },
  },
}
