local servers = require("plugins.lsp.servers")
local formatters_by_ft = require("plugins.lsp.formatters")

return {
    {
        "williamboman/mason.nvim",
        lazy = false,
        opts = {}
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "williamboman/mason.nvim",
            "saghen/blink.cmp"
        },
        config = function ()
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
                callback = function (ev)
                    local opts = { buffer = ev.buf }
                    vim.keymap.set(
                        "n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Goto definition" })
                    )
                    vim.keymap.set(
                        "n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Goto references" })
                    )
                    vim.keymap.set(
                        "n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" })
                    )
                    vim.keymap.set(
                        "n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" })
                    )
                    vim.keymap.set(
                        { "n", "v" }, "<leader>ca", vim.lsp.buf.code_action,
                        vim.tbl_extend("force", opts, {
                            desc = "Code action"
                        })
                    )
                    vim.keymap.set(
                        "n", "<leader>dl", vim.diagnostic.open_float,
                        vim.tbl_extend("force", opts, {
                            desc = "Line diagnostics"
                        })
                    )
                end
            })

            local blink = require("blink.cmp")
            for server_name, server_opts in pairs(servers) do
                server_opts.capabilities = blink.get_lsp_capabilities(server_opts.capabilities)
                if vim.lsp.config then
                    vim.lsp.config(server_name, server_opts)
                    vim.lsp.enable(server_name)
                else
                    require("lspconfig")[server_name].setup(server_opts)
                end
            end
        end
    },
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        keys = {
            {
                "<leader>cf",
                function ()
                    require("conform").format({ async = true, lsp_format = "fallback" })
                end,
                mode = { "n", "v" },
                desc = "Format buffer"
            }
        },
        opts = {
            formatters_by_ft = formatters_by_ft,
            format_on_save = {
                timeout_ms = 500,
                lsp_format = "fallback"
            }
        }
    }
}
