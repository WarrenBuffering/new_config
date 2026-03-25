-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.deprecation_warnings = false

vim.opt.nu = true -- Enable absolute line numbers along with relative numbers
vim.opt.hlsearch = true -- Disable highlight search
vim.opt.updatetime = 50 -- Set a faster update time (50ms instead of LazyVim's default 200ms)
vim.opt.colorcolumn = "120" -- Set color column at 120 characters
-- vim.opt.signcolumn = "no" -- Hide the Git Signs Column

-- Initialize database configuration
-- vim.g.dbs = {
--  { name = "staging", url = "postgres://postgres:mypassword@localhost:5432/my-staging-db" },
--  { name = "wp", url = "mysql://root@localhost/wp_awesome" },
--  {
--   name = "production",
--   url = function()
--     return vim.fn.system("get-prod-url")
--   end,
-- },
-- }
