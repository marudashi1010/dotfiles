return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      return vim.tbl_deep_extend("force", opts or {}, {
        scroll = { enabled = false },
        picker = {
          sources = {
            explorer = {
              -- git_status = false,
              win = {
                list = {
                  keys = {
                    ["o"] = "confirm",
                  },
                },
              },
            },
          },
        },
      })
    end,
  },
}
