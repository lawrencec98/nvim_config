return {
  "saghen/blink.cmp",
  version = "*",  -- use a release, which comes with a prebuilt binary
  opts = {
    keymap = { preset = "super-tab",
            ["<CR>"] = { "accept", "fallback" },},
    completion = {
      list = { selection = { preselect = false } },
      documentation = { auto_show = true },  -- show docs next to the menu
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    signature = { enabled = true },  -- show function parameters while typing
  },
}
