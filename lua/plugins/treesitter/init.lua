local textobjects = require("plugins.treesitter.textobjects")

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        lazy = false,
        opts = {
            -- 在 treesitter 配置的 opts 中补充
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<C-space>",
                    node_incremental = "<C-space>",
                    scope_incremental = false,
                    node_decremental = "<bs>"
                }
            }
        },
        dependencies = {
            {
                "nvim-treesitter/nvim-treesitter-textobjects",
                branch = "main"
            }
        },
        config = function ()
            local ts = require("nvim-treesitter")
            ts.setup({})

            local parsers = { "lua", "vim", "vimdoc", "markdown", "markdown_inline", "json", "bash", "python" }
            ts.install(parsers)

            -- 启用 Treesitter 高亮与缩进
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("UserTreesitterEnable", { clear = true }),
                callback = function (ev)
                    pcall(vim.treesitter.start, ev.buf)
                    if vim.bo[ev.buf].filetype ~= "markdown" then
                        vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end
            })

            -- 绑定文本对象与跳转键位
            require("nvim-treesitter-textobjects").setup({
                move = {
                    set_jumps = true
                }
            })
            textobjects.setup_keymaps()
        end
    }
}
