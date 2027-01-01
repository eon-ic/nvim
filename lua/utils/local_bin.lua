-- utils/local_bin.lua
local M = {}
function M.get(root, name, mason_name)
    local p = (root or vim.fn.getcwd()) .. "/node_modules/.bin/" .. name
    vim.notify("local_bin: root=" .. tostring(root) .. " path=" .. p .. " exec=" .. vim.fn.executable(p))
    if vim.fn.executable(p) == 1 then
        return p
    end
    return vim.fn.stdpath("data") .. "/mason/bin/" .. (mason_name or name)
end
return M
