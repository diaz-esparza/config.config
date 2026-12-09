local function item_rank(item)
    local kind = require("blink.cmp.types").CompletionItemKind
    local kind_rank = {
        [kind.Method] = 1,
        [kind.Function] = 1,
        [kind.Property] = 2,
        [kind.Field] = 3,
        [kind.Variable] = 3,
    }

    local label = item.label or ""
    if label:match "^__.*__$" then
        return 30
    elseif label:match "^_" then
        return 20
    end
    return kind_rank[item.kind] or 10
end

local function compare_items(a, b)
    local ra, rb = item_rank(a), item_rank(b)
    if ra ~= rb then
        return ra < rb
    end
end

return function(_, opts)
    opts.keymap = opts.keymap or {}
    opts.keymap["<Tab>"] = { "select_next", "fallback" }
    opts.keymap["<S-Tab>"] = { "select_prev", "fallback" }

    opts.sources = vim.tbl_deep_extend("force", opts.sources or {}, {
        default = { "lsp", "path", "buffer" },
        providers = {
            lsp = {
                transform_items = function(_, items)
                    local snippet =
                        require("blink.cmp.types").CompletionItemKind.Snippet
                    return vim.tbl_filter(function(item)
                        return item.kind ~= snippet
                    end, items)
                end,
            },
        },
    })

    opts.fuzzy = opts.fuzzy or {}
    opts.fuzzy.sorts = {
        "exact",
        "score",
        compare_items,
        "sort_text",
        "label",
    }
end
