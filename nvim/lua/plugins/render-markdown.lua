return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
  -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
  -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    code = {
      -- pale mint bg for `inline code` instead of the default gray
      -- (ColorColumn), fg is left alone (still green)
      highlight_inline = "RenderMarkdownInlineCodeBg",
    },
  },
  config = function(_, opts)
    require("render-markdown").setup(opts)
    local function set_hl()
      vim.api.nvim_set_hl(0, "RenderMarkdownInlineCodeBg", { bg = "#e2f1df" })
    end
    set_hl()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })
  end,
}
