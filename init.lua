-- 设置 Leader 键（必须在插件加载前设置）
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- 加载原生基础配置
require("config.options")
require("config.keymaps")
require("config.autocmds")
-- 仅在 Neovide 环境下加载
if vim.g.neovide then
    require("config/neovide")
end

-- 引导安装 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        lazyrepo,
        lazypath
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." }
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)
-- 加载 lua/plugins/ 下的所有插件规范
require("lazy").setup("plugins", {
    rocks = {
        enabled = false
    },
    change_detection = {
        notify = false
    },
    checker = { enabled = true, notify = false }
})
