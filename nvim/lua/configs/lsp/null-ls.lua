local M = {}

local entries = {
    { "sqruff", function(b) return b.diagnostics.sqruff end },
    { "stylua", function(b) return b.formatting.stylua end },
    { nil, function(b) return b.formatting.styler end },
    { "mdformat", function(b) return b.formatting.mdformat end },
    { "pretty-php", function(b) return b.formatting.pretty_php end },
}

function M.mason_packages()
    local pkgs = {}
    for _, entry in ipairs(entries) do
        if entry[1] then
            table.insert(pkgs, entry[1])
        end
    end
    return pkgs
end

function M.opts()
    local builtins = require("null-ls").builtins
    local sources = {}
    for _, entry in ipairs(entries) do
        table.insert(sources, entry[2](builtins))
    end
    return { sources = sources }
end

return M
