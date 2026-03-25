return {
  "taigrr/neocrush.nvim",
  -- dir = '~/code/foss/neocrush.nvim',
  dependencies = { "taigrr/glaze.nvim" },
  event = "VeryLazy",
  opts = {},
  keys = {
    { "<leader>cc", "<cmd>CrushToggle<cr>", desc = "Toggle Crush terminal", mode = { "n", "t" } },
    { "<leader>cf", "<cmd>CrushFocus<cr>", desc = "Focus Crush terminal" },
    { "<leader>cx", "<cmd>CrushCancel<cr>", desc = "Cancel Crush", mode = { "n", "t", "v", "i" } },
    { "<leader>ccr", "<cmd>CrushRestart<cr>", desc = "Restart Crush", mode = { "n", "t", "v", "i" } },
  },
}
