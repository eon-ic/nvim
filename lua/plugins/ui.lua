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
        },
        config = function (_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme("catppuccin")
        end
    },
    {
        "nvim-tree/nvim-web-devicons",
        lazy = true
    },
    {
        "akinsho/bufferline.nvim",
        version = "*",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            -- 左右切换（与 config/keymaps.lua 互补或替代原生 bnext/bprevious）
            { "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
            { "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },

            -- 调整标签顺序
            { "<leader>b<", "<cmd>BufferLineMovePrev<CR>", desc = "Move buffer prev" },
            { "<leader>b>", "<cmd>BufferLineMoveNext<CR>", desc = "Move buffer next" },

            -- 固定 / 交互式选择跳转
            { "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Toggle pin buffer" },
            { "<leader>bj", "<cmd>BufferLinePick<CR>", desc = "Pick buffer to jump" },
            { "<leader>bc", "<cmd>BufferLinePickClose<CR>", desc = "Pick buffer to close" },

            -- 批量清理
            { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<CR>", desc = "Close non-pinned buffers" },
            { "<leader>br", "<cmd>BufferLineCloseRight<CR>", desc = "Close buffers to the right" },
            { "<leader>bl", "<cmd>BufferLineCloseLeft<CR>", desc = "Close buffers to the left" },

            -- Alt + 数字按位置直达前 9 个标签
            { "<A-1>", "<cmd>BufferLineGoToBuffer 1<CR>", desc = "Go to buffer 1" },
            { "<A-2>", "<cmd>BufferLineGoToBuffer 2<CR>", desc = "Go to buffer 2" },
            { "<A-3>", "<cmd>BufferLineGoToBuffer 3<CR>", desc = "Go to buffer 3" },
            { "<A-4>", "<cmd>BufferLineGoToBuffer 4<CR>", desc = "Go to buffer 4" },
            { "<A-5>", "<cmd>BufferLineGoToBuffer 5<CR>", desc = "Go to buffer 5" },
            { "<A-6>", "<cmd>BufferLineGoToBuffer 6<CR>", desc = "Go to buffer 6" },
            { "<A-7>", "<cmd>BufferLineGoToBuffer 7<CR>", desc = "Go to buffer 7" },
            { "<A-8>", "<cmd>BufferLineGoToBuffer 8<CR>", desc = "Go to buffer 8" },
            { "<A-9>", "<cmd>BufferLineGoToBuffer 9<CR>", desc = "Go to buffer 9" }
        },
        opts = {
            options = {
                mode = "buffers",
                --  numbers = "ordinal",
                diagnostics = "nvim_lsp",
                always_show_bufferline = true,
                show_buffer_close_icons = true,
                show_close_icon = false,
                separator_style = "thin",
                close_command = function (n)
                    Snacks.bufdelete.delete(n)
                end,
                right_mouse_command = function (n)
                    Snacks.bufdelete.delete(n)
                end,
                offsets = {
                    {
                        filetype = 'snacks_layout_box',
                        text = '󰙅  File Explorer',
                        separator = true
                    }
                }
            }
        }
    },
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = function ()
            return {
                options = {
                    theme = "auto",
                    globalstatus = true,
                    section_separators = { left = "", right = "" },
                    component_separators = { left = "", right = "" },
                    disabled_filetypes = { statusline = { "snacks_dashboard" } }
                },
                sections = {
                    lualine_a = { { "mode", separator = { left = "" }, right_padding = 2 } },
                    lualine_b = { "branch", "diff", "diagnostics" },
                    lualine_c = { { "filename", path = 1 } },
                    lualine_x = {
                        {
                            function ()
                                local clients = vim.lsp.get_clients({ bufnr = 0 })
                                if #clients == 0 then
                                    return ""
                                end
                                local names = {}
                                for _, client in ipairs(clients) do
                                    table.insert(names, client.name)
                                end
                                return " " .. table.concat(names, ",")
                            end
                        },
                        "encoding",
                        "filetype"
                    },
                    lualine_y = { "progress" },
                    lualine_z = { { "location", separator = { right = "" }, left_padding = 2 } }
                }
            }
        end
    },
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            bigfile = { enabled = true },
            dashboard = { enabled = true },
            indent = {
                enabled = true,
                animate = { enabled = false }
            },
            input = { enabled = true },
            notifier = {
                enabled = true,
                timeout = 3000,
                style = "compact"
            },
            quickfile = { enabled = true },
            styles = {
                float = {
                    border = "rounded"
                }
            }
        },
        keys = {
            { "<leader>un", function () Snacks.notifier.hide() end, desc = "Dismiss notifications" },
            { "<leader>nh", function () Snacks.notifier.show_history() end, desc = "Notification history" }
        }
    },
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "folke/snacks.nvim"
        },
        opts = {
            cmdline = {
                enabled = true,
                view = "cmdline_popup"
            },
            lsp = {
                markdown = {
                    override = {
                        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                        ["vim.lsp.util.stylize_markdown"] = true
                    }
                }
            },
            messages = {
                enabled = true,
                view = "notify",
                view_warn = "notify",
                view_error = "notify"
            },
            popupmenu = {
                enabled = true,
                backend = "nui"
            },
            views = {
                cmdline_popup = {
                    position = {
                        row = "40%",
                        col = "50%"
                    },
                    size = {
                        width = 60,
                        height = "auto"
                    },
                    border = {
                        style = "rounded"
                    }
                },
                cmdline_popupmenu = {
                    relative = "editor",
                    position = {
                        row = "45%",
                        col = "50%"
                    },
                    size = {
                        width = 60,
                        height = 10
                    },
                    border = {
                        style = "rounded"
                    }
                }
            },
            presets = {
                bottom_search = true,
                long_message_to_split = true,
                inc_rename = false
            }
        }
    }
}
