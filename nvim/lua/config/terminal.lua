local keymap = vim.keymap
keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

---@class FloatingState
---@field buf integer
---@field win integer

---@type { floating: FloatingState }
local state = {
  floating = {
    buf = -1,
    win = -1,
  },
}

---@class FloatingWindowOpts
---@field buf? integer
---@field width_ratio? number
---@field height_ratio? number
---@field border? string

---@param opts? FloatingWindowOpts
---@return integer buf, integer win
local function create_floating_window(opts)
  opts = opts or {}
  local width = math.floor(vim.o.columns * (opts.width_ratio or 0.8))
  local height = math.floor(vim.o.lines * (opts.height_ratio or 0.8))
  local row = math.floor((vim.o.lines - height) / 2 - 1)
  local col = math.floor((vim.o.columns - width) / 2)
  local buf = opts.buf or -1

  if not vim.api.nvim_buf_is_valid(buf) then
    buf = vim.api.nvim_create_buf(false, true) -- Create a new scratch buffer
  end
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = opts.border or "rounded",
  })

  return buf, win
end

vim.api.nvim_create_user_command("TermFloat", function()
  if not vim.api.nvim_win_is_valid(state.floating.win) then
    local buf, win = create_floating_window({ buf = state.floating.buf })
    state.floating.buf = buf
    state.floating.win = win
    if vim.bo[buf].buftype ~= "terminal" then
      vim.cmd.term()
      vim.cmd.startinsert()
    end
  else
    vim.api.nvim_win_hide(state.floating.win)
  end
end, { desc = "Open a floating terminal window" })

keymap.set({ "n", "t" }, "<leader>ft", "<cmd>TermFloat<CR>", { desc = "Open floating [T]erminal" })
