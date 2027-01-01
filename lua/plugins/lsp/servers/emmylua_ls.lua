return {
    cmd = { "emmylua_ls" },
    filetypes = { "lua" },
    root_markers = { ".emmyrc.json", ".luarc.json", ".git" },
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT"
            },
            diagnostics = {
                globals = { "vim", "Snacks" }
            },
            workspace = {
                library = {
                    vim.env.VIMRUNTIME
                }
            }
        }
    }
}
