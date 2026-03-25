return {
  "kristijanhusak/vim-dadbod-ui",
  dependencies = {
    { "tpope/vim-dadbod", lazy = true },
    { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true }, -- Optional
  },
  cmd = {
    "DBUI",
    "DBUIToggle",
    "DBUIAddConnection",
    "DBUIFindBuffer",
    "DBUILastQueryInfo",
    "DbHelp",
  },
  keys = {
    { "<leader>du", "<cmd>DBUIToggle<CR>", desc = "Database UI: toggle" },
    { "<leader>da", "<cmd>DBUIAddConnection<CR>", desc = "Database UI: add connection" },
    { "<leader>df", "<cmd>DBUIFindBuffer<CR>", desc = "Database UI: find query buffer" },
    { "<leader>dh", "<cmd>DbHelp<CR>", desc = "Database UI: help" },
    { "<leader>di", "<cmd>DBUILastQueryInfo<CR>", desc = "Database UI: last query info" },
  },
  init = function()
    vim.g.db_ui_use_nerd_fonts = 1
  end,
  config = function()
    local group = vim.api.nvim_create_augroup("AndrewDbUiKeymaps", { clear = true })
    local db_help_lines = {
      "Database UI",
      "",
      "Global",
      "  <leader>du  Toggle DBUI",
      "  <leader>da  Add connection",
      "  <leader>df  Find query buffer",
      "  <leader>di  Last query info",
      "  <leader>dh  Open this help",
      "",
      "DBUI drawer",
      "  h           Parent node",
      "  l / <CR>    Open node",
      "  v           Open in vertical split",
      "  j / k       Next / previous item",
      "  J / K       Last / first item",
      "  a           Add connection",
      "  r           Rename item",
      "  x           Delete item",
      "  .           Refresh",
      "  ?           Toggle details",
      "  q           Quit drawer",
      "",
      "SQL query buffer",
      "  <leader>dr  Run query",
      "  <leader>dw  Save query",
      "  <leader>db  Edit bind parameters",
      "",
      "Result buffer",
      "  <leader>dr  Toggle result layout",
      "  gf          Jump to foreign key",
      "  yc          Yank cell value",
      "  yh          Yank column header",
      "",
      "Window movement",
      "  Ctrl-h/j/k/l  Move between windows",
    }

    vim.api.nvim_create_user_command("DbHelp", function()
      local buf = vim.api.nvim_create_buf(false, true)
      vim.api.nvim_buf_set_lines(buf, 0, -1, false, db_help_lines)
      vim.bo[buf].bufhidden = "wipe"
      vim.bo[buf].filetype = "markdown"

      local width = 44
      local height = #db_help_lines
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
        title = " DB Help ",
        title_pos = "center",
      })

      vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf, silent = true, desc = "Close DB help" })
      vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", { buffer = buf, silent = true, desc = "Close DB help" })
      vim.wo[win].wrap = false
      vim.wo[win].cursorline = true
    end, { desc = "Show database keymaps and workflow help" })

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "dbui",
      callback = function(event)
        local opts = { buffer = event.buf, silent = true }

        vim.keymap.set("n", "l", "<Plug>(DBUI_SelectLine)", vim.tbl_extend("force", opts, { desc = "DBUI: open node" }))
        vim.keymap.set(
          "n",
          "<CR>",
          "<Plug>(DBUI_SelectLine)",
          vim.tbl_extend("force", opts, { desc = "DBUI: open node" })
        )
        vim.keymap.set(
          "n",
          "v",
          "<Plug>(DBUI_SelectLineVsplit)",
          vim.tbl_extend("force", opts, { desc = "DBUI: open in vertical split" })
        )
        vim.keymap.set("n", "h", "<Plug>(DBUI_GotoParentNode)", vim.tbl_extend("force", opts, { desc = "DBUI: parent node" }))
        vim.keymap.set("n", "j", "<Plug>(DBUI_GotoNextSibling)", vim.tbl_extend("force", opts, { desc = "DBUI: next item" }))
        vim.keymap.set("n", "k", "<Plug>(DBUI_GotoPrevSibling)", vim.tbl_extend("force", opts, { desc = "DBUI: previous item" }))
        vim.keymap.set("n", "J", "<Plug>(DBUI_GotoLastSibling)", vim.tbl_extend("force", opts, { desc = "DBUI: last item" }))
        vim.keymap.set("n", "K", "<Plug>(DBUI_GotoFirstSibling)", vim.tbl_extend("force", opts, { desc = "DBUI: first item" }))
        vim.keymap.set("n", "a", "<Plug>(DBUI_AddConnection)", vim.tbl_extend("force", opts, { desc = "DBUI: add connection" }))
        vim.keymap.set("n", "r", "<Plug>(DBUI_RenameLine)", vim.tbl_extend("force", opts, { desc = "DBUI: rename item" }))
        vim.keymap.set("n", "x", "<Plug>(DBUI_DeleteLine)", vim.tbl_extend("force", opts, { desc = "DBUI: delete item" }))
        vim.keymap.set("n", ".", "<Plug>(DBUI_Redraw)", vim.tbl_extend("force", opts, { desc = "DBUI: refresh" }))
        vim.keymap.set("n", "?", "<Plug>(DBUI_ToggleDetails)", vim.tbl_extend("force", opts, { desc = "DBUI: toggle details" }))
        vim.keymap.set("n", "q", "<Plug>(DBUI_Quit)", vim.tbl_extend("force", opts, { desc = "DBUI: quit drawer" }))
      end,
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = { "sql", "mysql", "plsql" },
      callback = function(event)
        if vim.b[event.buf].dbui_db_key_name == nil or vim.b[event.buf].dbui_db_key_name == "" then
          return
        end

        local opts = { buffer = event.buf, silent = true }
        vim.keymap.set(
          "n",
          "<leader>dr",
          "<Plug>(DBUI_ExecuteQuery)",
          vim.tbl_extend("force", opts, { desc = "Database: run query" })
        )
        vim.keymap.set(
          "v",
          "<leader>dr",
          "<Plug>(DBUI_ExecuteQuery)",
          vim.tbl_extend("force", opts, { desc = "Database: run selected query" })
        )
        vim.keymap.set(
          "n",
          "<leader>dw",
          "<Plug>(DBUI_SaveQuery)",
          vim.tbl_extend("force", opts, { desc = "Database: save query" })
        )
        vim.keymap.set(
          "n",
          "<leader>db",
          "<Plug>(DBUI_EditBindParameters)",
          vim.tbl_extend("force", opts, { desc = "Database: edit bind parameters" })
        )
      end,
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "dbout",
      callback = function(event)
        local opts = { buffer = event.buf, silent = true }
        vim.keymap.set(
          "n",
          "<leader>dr",
          "<Plug>(DBUI_ToggleResultLayout)",
          vim.tbl_extend("force", opts, { desc = "Database: toggle result layout" })
        )
        vim.keymap.set(
          "n",
          "gf",
          "<Plug>(DBUI_JumpToForeignKey)",
          vim.tbl_extend("force", opts, { desc = "Database: jump to foreign key" })
        )
        vim.keymap.set(
          "n",
          "yc",
          "<Plug>(DBUI_YankCellValue)",
          vim.tbl_extend("force", opts, { desc = "Database: yank cell value" })
        )
        vim.keymap.set(
          "n",
          "yh",
          "<Plug>(DBUI_YankHeader)",
          vim.tbl_extend("force", opts, { desc = "Database: yank column header" })
        )
      end,
    })
  end,
}
