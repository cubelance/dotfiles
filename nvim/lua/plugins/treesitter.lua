return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require("nvim-treesitter").setup({
      ensure_installed = {"lua", "luadoc", "qml", "qmljs", "javascript", "jsdoc"},
      highlight = { enable = true},
      indent = { enable = true },
    })
  end
}
