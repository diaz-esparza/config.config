return {
    {
        "mfussenegger/nvim-jdtls",
        ft = { "java" },
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            require("configs.lsp").setup()
        end,
    },
    {
        "nvimtools/none-ls.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = function()
            return require("configs.lsp.null-ls").opts()
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master", -- Keep the API used by the configs.setup call below.
        build = ":TSUpdate",
        opts = {
            auto_install = true,
        },
        config = function(_, opts)
            require("nvim-treesitter.configs").setup(opts)
        end,
    },
    {
        "noisesfromspace/touchup.nvim",
        ft = { "markdown" },
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        opts = {},
    },
}
