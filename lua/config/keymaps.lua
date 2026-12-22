vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = function(keys, fn, desc)
      vim.keymap.set("n", keys, fn, { buffer = args.buf, desc = desc })
    end

    map("gd", function() Snacks.picker.lsp_definitions() end,      "Go to definition")
    map("gD", vim.lsp.buf.declaration,                               "Go to declaration")
    map("gr", function() Snacks.picker.lsp_references() end,       "References")
    map("gI", function() Snacks.picker.lsp_implementations() end,  "Implementations")
    map("gy", function() Snacks.picker.lsp_type_definitions() end, "Type definition")
    map("<leader>ss", function() Snacks.picker.lsp_symbols() end,  "Symbols in file")
    map("<leader>sd", function() Snacks.picker.diagnostics() end,  "All diagnostics")
    map("<leader>cr", vim.lsp.buf.rename,                            "Rename")
    map("<leader>ca", vim.lsp.buf.code_action,                       "Code action")
    map("<leader>cf", function() vim.lsp.buf.format() end,           "Format file")

    -- clangd only: jump between foo.c and foo.h
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "clangd" then
      map("<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch source/header")
    end
  end,
})

Snacks.toggle.diagnostics():map("<leader>ud")
