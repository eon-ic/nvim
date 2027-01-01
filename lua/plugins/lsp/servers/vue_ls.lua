local local_bin = require("utils.local_bin")
return {
    cmd = function(dispatchers, config)
        return vim.lsp.rpc.start(
            { local_bin.get(config.root_dir, "vue-language-server"), "--stdio" },
            dispatchers
        )
    end,
    filetypes = { "vue" },
    root_markers = { "tsconfig.json", "package.json", ".git" },
}
