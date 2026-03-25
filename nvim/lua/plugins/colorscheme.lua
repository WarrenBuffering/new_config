return {
  {
    "uloco/bluloco.nvim",
    lazy = false,
    priority = 1000,
    dependencies = { "rktjmp/lush.nvim" },
    config = function()
      vim.o.termguicolors = true
      vim.o.background = "dark"
      require("bluloco").setup({
        style = "dark",
        transparent = false,
      })
      vim.cmd.colorscheme("bluloco")

      vim.api.nvim_create_user_command("ThemeBluLoco", function()
        vim.o.background = "dark"
        vim.cmd.colorscheme("bluloco")
      end, { desc = "Switch to bluloco" })

      vim.api.nvim_create_user_command("ThemeSolarizedLight", function()
        vim.o.background = "light"
        vim.cmd.colorscheme("solarized")
      end, { desc = "Switch to solarized light" })
    end,
  },
  {
    "maxmx03/solarized.nvim",
    lazy = false,
    priority = 999,
    opts = {},
    config = function(_, opts)
      vim.o.termguicolors = true
      require("solarized").setup(opts)
    end,
  },
}
