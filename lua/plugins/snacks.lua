return {
  {
    "folke/snacks.nvim",
    opts = {
      terminal = {
        win = {
          position = "float",
          border = "rounded",
          height = 0.85,
          width = 0.85,
          padding = true,
          backdrop = 70, -- only works if colorscheme transparency is set to false
          -- window options
          wo = {
            winhighlight = "NormalFloat:SnacksTerminalFloat,FloatBorder:SnacksTerminalBorder",
          },
        },
      },
    },
    config = function(_, opts)
      require("snacks").setup(opts)
      vim.api.nvim_set_hl(0, "SnacksTerminalBorder", { fg = "#7aa2f7" })
      vim.api.nvim_set_hl(0, "SnacksTerminalFloat", { bg = "NONE" })
    end,
  },
}
