-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("config.terminal")

vim.g.netrw_banner = 0

vim.api.nvim_create_user_command("Cmds", function()
  vim.cmd("Telescope commands")
end, { desc = "Browse commands with descriptions" })

vim.api.nvim_create_user_command("Maps", function()
  vim.cmd("Telescope keymaps")
end, { desc = "Browse keymaps with descriptions" })

vim.api.nvim_create_user_command("Hub", function()
  local lines = {
    "Neovim Hub",
    "",
    "Discovery",
    "  :Cmds           Browse commands with descriptions",
    "  :Maps           Browse keymaps with descriptions",
    "  <leader>        Pause to open WhichKey",
    "",
    "Database",
    "  :DbHelp         Database UI keymaps and workflow help",
    "  <leader>du      Toggle database UI",
    "",
    "Templates",
    "  :TemplateHelp   Show template help",
    "  :Create         Create from any template",
    "",
    "Themes",
    "  :ThemeBluLoco         Switch to bluloco",
    "  :ThemeSolarizedLight  Switch to solarized light",
    "",
    "Built-in help",
    "  :help {topic}   Open Vim/Neovim help for a topic",
    "",
    "Press q or Esc to close",
  }

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].filetype = "markdown"

  local width = 48
  local height = #lines
  local row = math.floor((vim.o.lines - height) / 2 - 1)
  local col = math.floor((vim.o.columns - width) / 2)

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.max(row, 1),
    col = math.max(col, 0),
    style = "minimal",
    border = "rounded",
    title = " Hub ",
    title_pos = "center",
  })

  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf, silent = true, desc = "Close hub" })
  vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", { buffer = buf, silent = true, desc = "Close hub" })
  vim.wo[win].wrap = false
  vim.wo[win].cursorline = true
end, { desc = "Open the command and workflow hub" })

-- recognize fastfile as ruby for lsp
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "Fastfile",
  callback = function()
    vim.bo.filetype = "ruby"
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*/*-List-*",
  callback = function()
    vim.bo.modified = false -- Automatically clear the 'modified' flag
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "dbui", "netrw" },
  callback = function()
    vim.b.flash_disable = true
  end,
})

-- Load custom template manager
require("templates").setup()
