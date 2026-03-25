return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  lazy = false,
  opts = {
    menu = {
      width = vim.api.nvim_win_get_width(0) - 4,
    },
    settings = {
      save_on_toggle = true,
    },
  },
  keys = {
    {
      "<leader>a",
      function()
        require("harpoon"):list():add()
      end,
      mode = "n",
      desc = "Add file to Harpoon buffer",
    },
    {
      "<C-h>",
      function()
        local harpoon = require("harpoon")
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end,
      mode = "n",
      desc = "Show Harpoon quick menu",
    },
    {
      "<leader>1",
      function()
        require("harpoon"):list():select(1)
      end,
      mode = "n",
      desc = "Harpoon jump to file 1",
    },
    {
      "<leader>2",
      function()
        require("harpoon"):list():select(2)
      end,
      mode = "n",
      desc = "Harpoon jump to file 2",
    },
    {
      "<leader>3",
      function()
        require("harpoon"):list():select(3)
      end,
      mode = "n",
      desc = "Harpoon jump to file 3",
    },
    {
      "<leader>4",
      function()
        require("harpoon"):list():select(4)
      end,
      mode = "n",
      desc = "Harpoon jump to file 4",
    },
  },
}
