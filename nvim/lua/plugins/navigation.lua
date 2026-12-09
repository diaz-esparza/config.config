return {
    {
        "christoomey/vim-tmux-navigator",
        lazy = false,
    },
    {
        "m00qek/baleia.nvim",
        version = "*",
        submodules = false,

        config = function()
            vim.g.baleia = require("baleia").setup {}
            vim.api.nvim_create_user_command("BaleiaColorize", function()
                vim.g.baleia.once(vim.api.nvim_get_current_buf())
            end, { bang = true })
            vim.api.nvim_create_user_command(
                "BaleiaLogs",
                vim.g.baleia.logger.show,
                { bang = true }
            )
        end,
    },

    {
        "nvim-tree/nvim-tree.lua",
        opts = {
            renderer = {
                group_empty = true,
                full_name = true,
            },
        },
    },

    {
        "sindrets/diffview.nvim",
        cmd = {
            "DiffviewOpen",
            "DiffviewClose",
            "DiffviewToggleFiles",
            "DiffviewFocusFiles",
            "DiffviewRefresh",
            "DiffviewFileHistory",
        },
        dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
        keys = {
            { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Open git diff" },
            {
                "<leader>gD",
                "<cmd>DiffviewFileHistory %<CR>",
                desc = "Git file history",
            },
            { "<leader>gh", "<cmd>DiffviewFileHistory<CR>", desc = "Git history" },
        },
        opts = {},
    },
}
