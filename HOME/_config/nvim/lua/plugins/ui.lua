return {
  {
    "akinsho/bufferline.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.always_show_bufferline = true
    end,
  },
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        message = { enabled = false },
        progress = { enabled = false },
      },
    },
  },
  --{
  --  "Aasim-A/scrollEOF.nvim",
  --  event = { "CursorMoved", "WinScrolled" },
  --},
}
