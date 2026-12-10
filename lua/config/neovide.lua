-- ==========================================
-- 1. 跨平台字体与排版 (针对 Arch 和 Windows 微调)
-- ==========================================
if vim.fn.has("win32") == 1 then
    -- Windows 下字体度量通常偏大，适当调小字号，增加行间距
    vim.o.guifont = "JetBrainsMono Nerd Font:11,Sarasa Mono SC:11"
    vim.opt.linespace = 2
else
    -- Linux (Arch) 下使用标准字号
    vim.o.guifont = "JetBrainsMono Nerd Font:12,Sarasa Mono SC:12"
    vim.opt.linespace = 4
end

-- ==========================================
-- 2. 窗口与视觉体验
-- ==========================================
vim.g.neovide_scale_factor = 0.8
vim.g.neovide_opacity = 1.0                -- 整体透明度
vim.g.neovide_background_color = "#0C0C0C" -- 配合透明度使用的背景底色

-- 浮动窗口与补全菜单的透明度 (0-100)
vim.o.winblend = 20
vim.o.pumblend = 20

-- 输入时隐藏鼠标，保持专注
vim.g.neovide_hide_mouse_when_typing = true

-- ==========================================
-- 3. 丝滑动画与光标特效 (GPU 加速核心)
-- ==========================================
-- 滚动与位置动画时长
vim.g.neovide_scroll_animation_length = 0.25
vim.g.neovide_position_animation_length = 0.15

-- 光标物理动画
vim.g.neovide_cursor_animation_length = 0.13
vim.g.neovide_cursor_trail_size = 0.8
vim.g.neovide_cursor_antialiasing = true

-- 光标粒子特效 (可选: "railgun", "torpedo", "pixiedust", "sonicboom", "ripple", "wireframe")
-- 推荐 "railgun" (光束轨迹)，非常适合 Rust 开发的极客感
vim.g.neovide_cursor_vfx_mode = "railgun"
vim.g.neovide_cursor_vfx_opacity = 200.0
vim.g.neovide_cursor_vfx_particle_lifetime = 1.2
vim.g.neovide_cursor_vfx_particle_density = 5.0

-- ==========================================
-- 4. 快捷键映射 (GUI 专属)
-- ==========================================
-- 动态缩放 UI (类似浏览器 Ctrl + / Ctrl -)
local change_scale_factor = function (delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
end
vim.keymap.set("n", "<C-=>", function () change_scale_factor(1.25) end, { desc = "放大 Neovide UI" })
vim.keymap.set("n", "<C-->", function () change_scale_factor(1 / 1.25) end, { desc = "缩小 Neovide UI" })

-- Windows/Linux 下的系统级复制粘贴
vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr>", { desc = "保存文件" })
vim.keymap.set("v", "<C-c>", '"+y', { silent = true, desc = "系统复制" })
vim.keymap.set({ "n", "i", "v", "c", "t" }, "<C-v>", '"+gP', { silent = true, desc = "系统粘贴" })
