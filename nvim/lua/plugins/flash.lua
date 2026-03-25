return {
  "folke/flash.nvim",
  opts = {
    modes = {
      char = {
        enabled = true,
      },
      search = {
        enabled = true,
      },
    },
    -- Disable flash.nvim for specific filetypes
    filetypes_denylist = { "dbui", "mysql", "postgresql", "sql", "netrw" },
  },
}
