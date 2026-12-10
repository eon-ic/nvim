return {
  -- 按需调整默认模型；API Key 建议通过环境变量注入（如 ANTHROPIC_API_KEY / OPENAI_API_KEY）
  anthropic = function(adapters)
    return adapters.extend("anthropic", {
      schema = {
        model = {
          default = "claude-sonnet-4-5",
        },
      },
    })
  end,

  -- 如需使用本地 Ollama，可取消下方注释并在 init.lua 中切换 adapter = "ollama"
  -- ollama = function(adapters)
  --   return adapters.extend("ollama", {
  --     schema = {
  --       model = {
  --         default = "qwen2.5-coder:14b",
  --       },
  --     },
  --   })
  -- end,
}
