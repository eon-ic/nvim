local adapter_builders = require("plugins.ai.adapters")

return {
  "olimorris/codecompanion.nvim",
  cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  keys = {
    { "<leader>aa", "<cmd>CodeCompanionChat Toggle<CR>", mode = { "n", "v" }, desc = "Toggle AI chat" },
    { "<leader>ai", "<cmd>CodeCompanion<CR>", mode = { "n", "v" }, desc = "Inline AI assistant" },
    { "<leader>ap", "<cmd>CodeCompanionActions<CR>", mode = { "n", "v" }, desc = "AI action palette" },
  },
  config = function()
    local cc_adapters = require("codecompanion.adapters")
    local configured_adapters = {}

    for name, builder in pairs(adapter_builders) do
      configured_adapters[name] = builder(cc_adapters)
    end

    require("codecompanion").setup({
      adapters = configured_adapters,
      interactions = {
        chat = {
          adapter = "anthropic",
        },
        inline = {
          adapter = "anthropic",
        },
      },
    })
  end,
}
