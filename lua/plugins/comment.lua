return {
  -- Comment.nvim plugin
  {
    "numToStr/Comment.nvim",
    config = function()
      -- Setup Comment.nvim
      require('Comment').setup({
        mappings = { basic = false, extra = false },
      })

      -- Set up keybindings
      local api = require('Comment.api')

      -- Comment current line
      vim.keymap.set("n", "<leader>//", function()
        api.toggle.linewise.current()
      end)

      -- Comment multiple lines
      vim.keymap.set(
        "n", "<leader>/", api.call('toggle.linewise', 'g@'),
        { expr = true }
      )
    end
  },
}
