vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    local repo = "https://github.com/folke/lazy.nvim.git"
    vim.fn.system {
        "git",
        "clone",
        "--filter=blob:none",
        repo,
        "--branch=stable",
        lazypath,
    }
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    { "NvChad/NvChad", lazy = false, branch = "v2.5", import = "nvchad.plugins" },
    { import = "plugins" },
}, require "configs.lazy")

dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

-- Local config, loaded after NvChad so it can override anything
require "options"
require "nvchad.autocmds"
require "mappings"

-- Machine-specific overrides (gitignored)
if vim.uv.fs_stat(vim.fn.stdpath "config" .. "/lua/local.lua") then
    require "local"
end
