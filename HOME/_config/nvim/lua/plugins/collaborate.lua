return {
  {
    "oflisback/obsidian-bridge.nvim",
    opts = {
      scroll_sync = true,
    },
    event = {
      "BufReadPre *.md",
      "BufNewFile *.md",
    },
    lazy = true,
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
}
