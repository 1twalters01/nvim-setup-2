return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "lua", "rust", "python", "javascript", "typescript", "scss" },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
