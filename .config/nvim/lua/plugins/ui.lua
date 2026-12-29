return {
   {
      "Mofiqul/vscode.nvim",
      priority = 1000,
      lazy = false,
      config = function()
         require("vscode").setup({
            transparent = true,
            italic_comments = true
         })

         vim.cmd.colorscheme("vscode")
      end
   },

   {
      "folke/which-key.nvim",
      event = "VeryLazy",
      opts = {
         delay = 666
      }
   },

   {
      "lewis6991/gitsigns.nvim",
      event = { "BufReadPre", "BufNewFile" },
      opts = {
         sign_priority = 100,
         diff_opts = {
            algorithm = "histogram",
            indent_heuristic = true,
            linematch = 60
         }
      },
      keys = {
         { "<Leader>vH", ":Gitsigns preview_hunk<CR>",        desc = "Preview hunk" },
         { "<Leader>vh", ":Gitsigns preview_hunk_inline<CR>", desc = "Preview hunk inline" },
         { "<Leader>vn", ":Gitsigns nav_hunk next<CR>",       desc = "Next hunk" },
         { "<Leader>vp", ":Gitsigns nav_hunk prev<CR>",       desc = "Previous hunk" },
         { "<Leader>vN", ":Gitsigns nav_hunk last<CR>",       desc = "Last hunk" },
         { "<Leader>vP", ":Gitsigns nav_hunk first<CR>",      desc = "First hunk" },
         { "<Leader>vb", ":Gitsigns blame_line<CR>",          desc = "Blame inline" },
         { "<Leader>vB", ":Gitsigns blame<CR>",               desc = "Blame" },
         { "<Leader>va", ":Gitsigns toggle_word_diff<CR>",    desc = "Diff (added)" },
         { "<Leader>vd", ":Gitsigns toggle_deleted<CR>",      desc = "Diff (deleted)" },
         { "<Leader>vs", ":Gitsigns select_hunk<CR>",         desc = "Stage selection",    mode = { "o", "x" } }
      }
   },

   {
      "folke/snacks.nvim",
      priority = 800,
      lazy = false,
      opts = {
         bigfile = {
            enabled = true
         },
         dashboard = {
            enabled = true,
            preset = {
               keys = {
                  { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
                  { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
                  { icon = " ", key = "g", desc = "Live Grep", action = ":lua Snacks.dashboard.pick('live_grep')" },
                  { icon = " ", key = "o", desc = "Old Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
                  { icon = " ", key = "G", desc = "Git", action = ":Git" },
                  { icon = " ", key = "d", desc = "Git diff", action = ":DiffviewOpen" },
                  { icon = " ", key = "h", desc = "Git history", action = ":DiffviewFileHistory" },
                  { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
                  { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
                  { icon = " ", key = "q", desc = "Quit", action = ":qa" },
               }
            },
            sections = {
               { section = "header" },
               {
                  pane = 2,
                  section = "terminal",
                  cmd = "cmatrix -a -b -u 10",
                  height = 6,
                  padding = 2,
               },
               { section = "keys", gap = 1, padding = 1 },
               { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
               { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
               {
                  pane = 2,
                  icon = " ",
                  title = "Git Status",
                  section = "terminal",
                  enabled = function()
                     return Snacks.git.get_root() ~= nil
                  end,
                  cmd = "git status --short --branch --renames",
                  height = 5,
                  padding = 1,
                  ttl = 5 * 60,
                  indent = 3,
               },
               { section = "startup" },
            }
         },
         input = {
            enabled = true
         },
         styles = {
            input = {
               backdrop = true
            }
         }
      }
   },

   {
      "j-hui/fidget.nvim",
      lazy = false,
      priority = 500,
      opts = {
         display = {
            done_ttl = 5
         },
         notification = {
            override_vim_notify = true
         }
      }
   }
}
