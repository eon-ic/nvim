local M = {}

function M.setup_keymaps()
  local select_to = require("nvim-treesitter-textobjects.select").select_textobject
  local move_to = require("nvim-treesitter-textobjects.move").goto_next_start
  local move_prev = require("nvim-treesitter-textobjects.move").goto_previous_start

  -- 文本对象选择（视觉模式 / 操作符等待模式）
  vim.keymap.set({ "x", "o" }, "af", function()
    select_to("@function.outer", "textobjects")
  end, { desc = "Select outer function" })

  vim.keymap.set({ "x", "o" }, "if", function()
    select_to("@function.inner", "textobjects")
  end, { desc = "Select inner function" })

  vim.keymap.set({ "x", "o" }, "ac", function()
    select_to("@class.outer", "textobjects")
  end, { desc = "Select outer class" })

  vim.keymap.set({ "x", "o" }, "ic", function()
    select_to("@class.inner", "textobjects")
  end, { desc = "Select inner class" })

  -- 函数与类跳转
  vim.keymap.set({ "n", "x", "o" }, "]f", function()
    move_to("@function.outer", "textobjects")
  end, { desc = "Next function start" })

  vim.keymap.set({ "n", "x", "o" }, "[f", function()
    move_prev("@function.outer", "textobjects")
  end, { desc = "Previous function start" })

  vim.keymap.set({ "n", "x", "o" }, "]c", function()
    move_to("@class.outer", "textobjects")
  end, { desc = "Next class start" })

  vim.keymap.set({ "n", "x", "o" }, "[c", function()
    move_prev("@class.outer", "textobjects")
  end, { desc = "Previous class start" })
end

return M
