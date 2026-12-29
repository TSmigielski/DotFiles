return {
   "ibhagwan/fzf-lua",
   dependencies = { "nvim-tree/nvim-web-devicons" },
   event = "VeryLazy",
   cmd = "FzfLua",
   config = function ()
      local fzf = require("fzf-lua")
      fzf.setup({
         keymap = {
            builtin = {
               true, -- Inherit fzf-lua's default binds
               ["<M-j>"] = "preview-down",
               ["<M-k>"] = "preview-up",
               -- Not <M-J>, since fzf-lua lowercases keys and it would collide with <M-j>
               ["<M-S-j>"] = "preview-half-page-down",
               ["<M-S-k>"] = "preview-half-page-up"
            },
            fzf = {
               true,
               ["alt-j"] = "preview-down",
               ["alt-k"] = "preview-up",
               ["alt-J"] = "preview-half-page-down",
               ["alt-K"] = "preview-half-page-up"
            }
         }
      })
      fzf.register_ui_select()
   end,
   keys = {
      {
         "<Leader>f",
         function()
            require("fzf-lua").global()
         end,
         desc = "FZF combo"
      },
      {
         "<Leader>g",
         function()
            require("fzf-lua").live_grep_native()
         end,
         desc = "FZF live grep"
      },
      {
         "<Leader>r",
         function()
            require("fzf-lua").resume()
         end,
         desc = "FZF resume"
      },
      {
         "<Leader>F",
         ":FzfLua<Cr>",
         desc = "FZF picker select"
      },
      {
         "<Leader>o",
         function()
            require("fzf-lua").oldfiles()
         end,
         desc = "FZF old files"
      },
      {
         "<Leader>s",
         function()
            require("fzf-lua").lsp_document_symbols()
         end,
         desc = "FZF LSP document symbols"
      }
   }
}
