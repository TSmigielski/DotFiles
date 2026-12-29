-- Open in last position
vim.api.nvim_create_autocmd("BufReadPost", {
   pattern = { "*" },
   callback = function()
      if (vim.fn.line("'\"") > 1 and vim.fn.line("'\"") <= vim.fn.line("$")) then
         vim.cmd("normal! g'\"")
      end
   end
})

-- Highlight on yank
local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
   callback = function()
      vim.hl.on_yank()
   end,
   group = highlight_group,
   pattern = "*",
})

-- Treesitter-based indentation (only where a parser exists, so filetypes without one keep their own indent rules)
vim.api.nvim_create_autocmd("FileType", {
   pattern = "*",
   callback = function(event)
      if vim.treesitter.get_parser(event.buf, nil, { error = false }) then
         vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
   end
})

-- Auto-show/hide cursorline on window enter/exit
vim.api.nvim_create_augroup("CursorLine", { clear = true })
vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter", "FocusGained" }, {
   group = "CursorLine",
   callback = function()
      -- Check if the current window is a floating window (the dashboard has no cursorline either)
      if (vim.api.nvim_win_get_config(0).relative == "" and vim.bo.filetype ~= "snacks_dashboard") then
         vim.wo.cursorline = true
      end
   end
})
vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave", "FocusLost" }, {
   group = "CursorLine",
   callback = function()
      vim.wo.cursorline = false
   end
})
