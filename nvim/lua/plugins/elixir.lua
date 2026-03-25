return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    opts = {
      servers = {
        elixirls = {
          cmd = { "/opt/homebrew/opt/elixir-ls/libexec/language_server.sh" },
          settings = {
            elixirLS = {
              dialyzerEnabled = true,
            },
          },
          keys = {
            {
              "<leader>cp",
              function()
                local params = vim.lsp.util.make_position_params()
                LazyVim.lsp.execute({
                  title = "toPipe",
                  filter = "elixirls",
                  command = "manipulatePipes:serverid",
                  arguments = {
                    "toPipe",
                    params.textDocument.uri,
                    params.position.line,
                    params.position.character,
                  },
                })
              end,
              desc = "To Pipe",
            },
            {
              "<leader>cP",
              function()
                local params = vim.lsp.util.make_position_params()
                LazyVim.lsp.execute({
                  title = "fromPipe",
                  filter = "elixirls",
                  command = "manipulatePipes:serverid",
                  arguments = {
                    "fromPipe",
                    params.textDocument.uri,
                    params.position.line,
                    params.position.character,
                  },
                })
              end,
              desc = "From Pipe",
            },
          },
        },
      },
    },
  },
}
