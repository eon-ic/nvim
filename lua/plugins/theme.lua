return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        opts = {
            flavour = "mocha",
            transparent_background = false,
            styles = {
                comments = { "italic" },
                conditionals = { "italic" }
            },
            integrations = {
                blink_cmp = true,
                gitsigns = true,
                treesitter = true,
                which_key = true,
                snacks = true,
                bufferline = true
            }
        }
    },
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
        config = function ()
            vim.cmd("colorscheme tokyonight-moon")
        end
    }
}
