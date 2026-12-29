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
         sign_priority = 100
      }
   },

   {
      "folke/snacks.nvim",
      priority = 800,
      lazy = false,
      init = function()
         -- Hide the cursor while on the dashboard
         local default_guicursor = vim.o.guicursor
         local function hide_cursor()
            -- Set here, since loading a colorscheme clears custom highlights
            vim.api.nvim_set_hl(0, "HiddenCursor", { blend = 100, nocombine = true })
            vim.o.guicursor = "a:HiddenCursor"
         end

         -- Snacks sets up the dashboard buffer with all events ignored, so FileType/BufEnter
         -- don't fire when it opens; SnacksDashboardOpened covers that case
         vim.api.nvim_create_autocmd("User", { pattern = "SnacksDashboardOpened", callback = hide_cursor })
         vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
            callback = function()
               if vim.bo.filetype == "snacks_dashboard" then
                  hide_cursor()
               else
                  vim.o.guicursor = default_guicursor
               end
            end
         })
      end,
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
                  { icon = " ", key = "G", desc = "Git", action = ":Git | only" },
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
