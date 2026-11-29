vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function(args)
    -- Not every filetype has a parser; skip those instead of erroring.
    if not pcall(vim.treesitter.start, args.buf) then
      return
    end

    -- Enable treesitter-based folding in every window showing this buffer.
    for _, win in ipairs(vim.fn.win_findbuf(args.buf)) do
      vim.wo[win].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[win].foldmethod = "expr"
    end
  end,
})
