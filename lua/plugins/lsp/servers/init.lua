local servers = {}

local dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
local mod = (...)

for _, file in ipairs(vim.fn.glob(dir .. "/*.lua", false, true)) do
    local name = vim.fn.fnamemodify(file, ":t:r")
    if name ~= "init" then
        servers[name] = require(mod .. "." .. name)
    end
end

return servers
