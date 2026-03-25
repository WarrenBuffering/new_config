return {
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "Gdiffsplit", "Gvdiffsplit", "Gedit" },
    keys = {
      { "<leader>gd", ":Gdiffsplit<CR>", desc = "Git Diff Split" },
    },
  },
}
