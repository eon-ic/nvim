local local_bin = require("utils.local_bin")
local vue_ls_path = vim.fn.stdpath("data")
    .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
return {
    cmd = function(dispatchers, config)
        return vim.lsp.rpc.start(
            { local_bin.get(config.root_dir, "typescript-language-server"), "--stdio" },
            dispatchers
        )
    end,
    init_options = {
        plugins = {
            {
                name = "@vue/typescript-plugin",
                location = vue_ls_path,
                languages = { "vue" },
                configNamespace = "typescript",
            },
        },
    },
    filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
    root_markers = { "tsconfig.json", "package.json", ".git" },
}
