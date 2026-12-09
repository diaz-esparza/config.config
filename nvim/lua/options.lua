require "nvchad.options"

local o = vim.o
local opt = vim.opt
local indent = 4

-- NvChad enables "unnamedplus"; keep the unnamed register local and copy yanks
-- to the system clipboard explicitly (see lua/mappings/autocmds.lua).
o.clipboard = ""

o.tabstop = indent
o.shiftwidth = indent
o.softtabstop = indent

o.cursorlineopt = "both"
o.relativenumber = true
o.scrolloff = 8
o.sidescrolloff = 8
o.showtabline = 2

o.inccommand = "split"
o.virtualedit = "block"
o.wildmode = "longest:full,full"

o.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.diffopt:append { "algorithm:patience", "linematch:60" }

if vim.fn.executable "rg" == 1 then
    o.grepprg = "rg --vimgrep"
end

