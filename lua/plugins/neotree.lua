return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    keys = {
      { "<leader>pv", "<cmd>Neotree reveal<cr>", desc = "Reveal file in Neotree" },
    },
    -- merge into existing opts instead of replacing them
    opts = function(_, opts)
      opts.window = opts.window or {}
      opts.window.position = "float"

      opts.window.popup = {
        size = {
          height = "85%",
          width = "80%",
        },
        position = "50%", -- center of the screen
        border = "rounded",
      }
      opts.filesystem = opts.filesystem or {}
      opts.filesystem.hijack_netrw_behavior = "open_current" -- handle `nvim <dir>` in current win

      -- close the tree as soon as a file is opened
      opts.event_handlers = opts.event_handlers or {}
      table.insert(opts.event_handlers, {
        event = "file_opened",
        handler = function()
          require("neo-tree.command").execute({ action = "close" })
        end,
      })

      return opts
    end,
  },

  -- still fine to keep this here
  { "akinsho/bufferline.nvim", enabled = false },
}
