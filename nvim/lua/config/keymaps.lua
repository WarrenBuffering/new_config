-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.g.mapleader = " "

local keymap = vim.keymap.set

-- Insert mode
keymap("i", "<Tab>", "<Right>", { noremap = true, silent = true })

-- Normal mode
keymap("n", "<leader>pv", vim.cmd.Ex, { desc = "[p]re[v]ious or exit" })
keymap("n", "<C-d>", "<C-d>zz", { desc = "scroll half a page down" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "scroll half a page up" })
keymap("n", "n", "nzzzv", { desc = "move to next search result and keep it in the middle of the screen" })
keymap("n", "N", "Nzzzv", { desc = "move to previous search result and keep it in the middle of the screen" })
keymap(
  "n",
  "J",
  "mzJ`z",
  { desc = "join the current line with the next line and keep the cursor at the beginning of the line" }
)
keymap("n", "Q", "<nop>", { desc = 'Disable the "Q" command' })
keymap("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>", { desc = "switch to another project in Tmux" })
keymap("n", "<leader>f", function()
  LazyVim.format({ force = true })
end, { desc = "format the current buffer" })
keymap(
  "n",
  "<leader>s",
  [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
  { desc = "replace all instances of the word under the cursor" }
)
keymap("n", "<leader>x", "<cmd>!chmod +x %<CR>", { desc = "make the current file executable" })
keymap("n", "<S-q>", function()
  Snacks.bufdelete()
end, { desc = "close the current buffer" })
keymap("n", "<leader>lg", "<cmd>LazyGit<CR>", { silent = true, remap = false, desc = "launch LazyGit" })
keymap(
  "n",
  "<leader>lgf",
  "<cmd>LazyGitFilterCurrentFile<CR>",
  { silent = true, remap = false, desc = "filter LazyGit for current file" }
)

-- Show diagnostics in a floating window for the current line
keymap("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- Telescope
keymap("n", "<leader>tf", "<cmd>Telescope find_files<CR>", { desc = "[t]elescope [f]iles" })
keymap("n", "<leader>tg", "<cmd>Telescope git_files<CR>", { desc = "[t]elescope [g]it" })
keymap("n", "<leader>td", "<cmd>Telescope diagnostics<CR>", { desc = "[t]elescope [d]iagnostics" })
keymap("n", "<leader>ts", function()
  require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
end, { desc = "[t]elescope [s]tring" })

-- Themes
keymap("n", "<leader>T1", "<cmd>ThemeBluLoco<CR>", { desc = "Theme: bluloco" })
keymap("n", "<leader>T2", "<cmd>ThemeSolarizedLight<CR>", { desc = "Theme: solarized light" })
keymap("n", "<leader>hh", "<cmd>Hub<CR>", { desc = "[h]elp [h]ub" })
keymap("n", "<leader>tk", "<cmd>Maps<CR>", { desc = "[t]elescope custom [k]eymaps" })
keymap("n", "<leader>tc", "<cmd>Cmds<CR>", { desc = "[t]elescope custom [c]ommands" })

-- Visual mode
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "move selected lines down one line" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "move selected lines up one line" })
keymap("v", "<leader>p", [["_dP]], { desc = "paste over selected text without affecting the clipboard" })
keymap({ "n", "v" }, "<leader>y", [["+y]], { desc = "copy selected text to the system clipboard" })
keymap({ "n", "v" }, "<leader>Y", [["+Y]], { desc = "copy the entire buffer to the system clipboard" })
keymap("v", "<", "<gv", { desc = "indent left and reselect" })
keymap("v", ">", ">gv", { desc = "indent right and reselect" })

-- Commenting
keymap("n", "<D-_>", "gcc", { remap = true, silent = true, desc = "comment out code in normal mode" })
keymap("v", "<D-_>", "gc", { remap = true, silent = true, desc = "comment out code in visual mode" })
