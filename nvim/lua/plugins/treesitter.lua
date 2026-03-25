return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "bash",
      "elixir",
      "heex",
      "eex",
      "gitignore",
      "go",
      "html",
      "http",
      "java",
      "javascript", -- JavaScript parser includes JSX support
      "jsdoc",
      "json",
      "kotlin",
      "lua",
      "markdown",
      "markdown_inline",
      "php",
      "python",
      "query",
      "regex",
      "sql",
      "todotxt",
      "typescript", -- TSX is handled by typescript
      "vim",
      "yaml",
    },
    highlight = {
      enable = true,
      disable = { "dbui" },
    },
    ignore_install = { "jsx", "tsx" }, -- Explicitly ignore jsx and tsx if not needed
  },
}
