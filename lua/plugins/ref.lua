return {
  "Michael-Zs/ref.nvim",
  config = function()
    require("ref").setup({
      prefix = "@",
      path_style = "relative", -- "filename" | "relative" | "absolute"
      root = function(buf)
        return LazyVim.root({ buf = buf })
      end,
      register = "+",
    })

    -- Keymaps
    vim.keymap.set("n", "<leader>ar", "<cmd>Ref<cr>", { desc = "Copy file ref" })
    vim.keymap.set("v", "<leader>ar", "<Esc><cmd>'<,'>Ref<cr>", { desc = "Copy file ref (visual)" })
  end,
}
