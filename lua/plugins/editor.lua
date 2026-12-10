return {
    {
        "folke/snacks.nvim",
        ---@type snacks.Config
        opts = {
            picker = { enabled = true },
            explorer = { enabled = true },
            lazygit = { enabled = true },
            bufdelete = { enabled = true },
            terminal = { enabled = true },
            words = { enabled = true }
        },
        keys = {
            {
                "<leader>e",
                function () Snacks.explorer() end,
                desc = "File explorer"
            },
            { "<leader>ff", function () Snacks.picker.files() end, desc = "Find files" },
            { "<leader>fg", function () Snacks.picker.grep() end, desc = "Live grep" },
            { "<leader>fb", function () Snacks.picker.buffers() end, desc = "Find buffers" },
            { "<leader>fh", function () Snacks.picker.help() end, desc = "Help pages" },
            { "<leader>gg", function () Snacks.lazygit() end, desc = "Lazygit" },
            { "<leader>bd", function () Snacks.bufdelete.delete() end, desc = "Delete current buffer" },
            { "<leader>bo", function () Snacks.bufdelete.other() end, desc = "Delete other buffers" },
            {
                "<C-/>",
                function ()
                    Snacks.terminal("/bin/fish", {
                        win = {
                            position = "float"
                        }
                    })
                end,
                mode = { "n", "t" },
                desc = "Toggle terminal"
            },
            { "]]", function () Snacks.words.jump(vim.v.count1) end, desc = "Next reference" },
            { "[[", function () Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference" }
        }
    },
    {
        "echasnovski/mini.pairs",
        event = "InsertEnter",
        opts = {}
    },
    {
        "folke/todo-comments.nvim",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {}
    },
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            signs = {
                add = { text = "+" },
                change = { text = "~" },
                delete = { text = "_" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" }
            }
        }
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            spec = {
                { "<leader>b", group = "Buffer" },
                { "<leader>c", group = "Code" },
                { "<leader>f", group = "Find / Search" },
                { "<leader>g", group = "Git" },
                { "<leader>u", group = "UI / Notifications" }
            }
        }
    }
}
