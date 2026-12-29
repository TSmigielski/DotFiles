return {
   {
      "rhysd/vim-clang-format",
      ft = {
         "arduino",
         "c",
         "cpp",
         "h"
      }
   },

   {
      "tpope/vim-fugitive",
      cmd = { "G", "Git", "Gedit", "Gsplit", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "Ggrep", "Glgrep", "GMove", "GDelete", "GBrowse" }
   },

   {
      "dlyongemallo/diffview.nvim",
      cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewRefresh", "DiffviewFileHistory" },
      keys = {
         { "<Leader>vc", ":DiffviewFileHistory<CR>", desc = "Commit history", silent = true },
         { "<Leader>vf", ":DiffviewFileHistory %<CR>", desc = "File history", silent = true },
      }
   },

   {
      "prettier/vim-prettier",
      keys = "<Leader>p",
      cmd = { "Prettier", "PrettierAsync", "PrettierPartial", "PrettierFragment", "PrettierVersion", "PrettierCli", "PrettierCliPath", "PrettierCliVersion" }
   },

   {
      "stevearc/oil.nvim",
      lazy = false,
      opts = {
         skip_confirm_for_simple_edits = true,
         watch_for_changes = true,
         view_options = {
            case_insensitive = true,
            is_hidden_file = function(name, bufnr)
               local patterns = {
                  "^%.",
                  "%.uid$"
               }

               for i, pattern in ipairs(patterns) do
                  if (name:match(pattern) ~= nil) then
                     return true
                  end
               end

               return false
            end
         }
      },
      keys = {
         { "-", ":Oil<Cr>", desc = "Open parent directory" }
      }
   },

   {
      "iamcco/markdown-preview.nvim",
      cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
      ft = { "markdown" },
      build = "cd app && yarn install",
      init = function()
         vim.g.mkdp_filetypes = { "markdown" }
      end
   },

   {
      "uga-rosa/ccc.nvim",
      event = { "BufReadPre", "BufNewFile" },
      opts = function()
         local ccc = require("ccc")
         return {
            highlighter = {
               auto_enable = true,
               lsp = true
            },
            inputs = {
               ccc.input.hsl,
               ccc.input.rgb
            },
            outputs = {
               ccc.output.hex
            },
            mappings = {
               ["<Tab>"] = ccc.mapping.cycle_input_mode
            }
         }
      end,
      keys = {
         { "<Leader>c", ":CccPick<Cr>", desc = "Color picker" }
      }
   },

   {
      "lambdalisue/vim-suda",
      cmd = { "SudaWrite", "SudaRead" }
   },

   {
      "EL-MASTOR/bufferlist.nvim",
      dependencies = "nvim-tree/nvim-web-devicons",
      keys = { { "<Leader><Leader>", ':BufferList<CR>', desc = "Open bufferlist" } },
      cmd = "BufferList",
      config = true
   }
}
