return {
    {
        dir = vim.fn.stdpath "config" .. "/local_plugins/block-gaps.nvim",
        name = "block-gaps",
        lazy = false,
        config = function()
            require("block_gaps").setup()
        end,
    },

    {
        dir = vim.fn.stdpath "config" .. "/local_plugins/PascalCamel_snake.nvim",
        name = "PascalCamel_snake",
        lazy = false,
    },

    {
        dir = vim.fn.stdpath "config" .. "/local_plugins/lsp-toggle.nvim",
        name = "lsp-toggle",
        lazy = false,
    },

    {
        "junegunn/vim-easy-align",
        init = function()
            vim.g.easy_align_delimiters = {
                [":"] = {
                    pattern = ":",
                    left_margin = 0,
                    right_margin = 1,
                    stick_to_left = 0,
                },
            }
        end,
        keys = {
            { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" }, desc = "Align text" },
        },
    },

    {
        "Vigemus/iron.nvim",
        ft = { "python", "r", "sh" },
        config = function()
            require "configs.iron"
        end,
    },
}
