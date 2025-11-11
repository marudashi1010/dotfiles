return {
  -- operator
  "kana/vim-operator-user",
  {
    "kana/vim-operator-replace",
    dependencies = { "kana/vim-operator-user" },
    config = function()
      vim.keymap.set({ "v", "n" }, "R", "<Plug>(operator-replace)", { desc = "Operator replace" })
    end,
  },
  {
    "rhysd/vim-operator-surround",
    dependencies = { "kana/vim-operator-user" },
    config = function()
      vim.keymap.set({ "v", "n" }, "sa", "<Plug>(operator-surround-append)", { desc = "Operator Surround Append" })
      vim.keymap.set({ "v", "n" }, "sd", "<Plug>(operator-surround-delete)", { desc = "Operator Surround Delete" })
      vim.keymap.set({ "v", "n" }, "sr", "<Plug>(operator-surround-replace)", { desc = "Operator Surround Replace" })
      vim.keymap.set(
        "n",
        "sdd",
        "<Plug>(operator-surround-delete)<Plug>(textobj-multiblock-a)",
        { desc = "Operator Surround Delete" }
      )
      vim.keymap.set(
        "n",
        "srr",
        "<Plug>(operator-surround-replace)<Plug>(textobj-multiblock-a)",
        { desc = "Operator Surround Replace" }
      )
    end,
  },

  -- textobj
  "kana/vim-textobj-user",
  { "kana/vim-textobj-entire", dependencies = { "kana/vim-textobj-user" } },
  { "kana/vim-textobj-line", dependencies = { "kana/vim-textobj-user" } },
  { "kana/vim-textobj-function", dependencies = { "kana/vim-textobj-user" } },
  { "kana/vim-textobj-jabraces", dependencies = { "kana/vim-textobj-user" } },
  { "kana/vim-textobj-indent", dependencies = { "kana/vim-textobj-user" } },
  { "mattn/vim-textobj-url", dependencies = { "kana/vim-textobj-user" } },
  { "thinca/vim-textobj-between", dependencies = { "kana/vim-textobj-user" } },
  { "anyakichi/vim-textobj-xbrackets", dependencies = { "kana/vim-textobj-user" } },
  { "RyanMcG/vim-textobj-dash", dependencies = { "kana/vim-textobj-user" } },
  { "sgur/vim-textobj-parameter", dependencies = { "kana/vim-textobj-user" } },
  { "osyo-manga/vim-textobj-multiblock", dependencies = { "kana/vim-textobj-user" } },
}
