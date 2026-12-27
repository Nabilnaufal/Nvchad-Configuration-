return {
  {
    "github/copilot.vim",
    lazy = false,
    init = function()
      -- jangan sembunyikan ghost text saat popup nvim-cmp terbuka
      vim.g.copilot_hide_during_completion = 0
    end,
  },
}
