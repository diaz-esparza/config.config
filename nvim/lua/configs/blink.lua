local UNDERSCORE = string.byte "_"

local function is_dunder(s)
    return #s >= 4
        and s:byte(1) == UNDERSCORE
        and s:byte(2) == UNDERSCORE
        and s:byte(-1) == UNDERSCORE
        and s:byte(-2) == UNDERSCORE
end

local function item_rank(item, kind_rank)
    local label = item.label
    if label and label:byte(1) == UNDERSCORE then
        return is_dunder(label) and 30 or 20
    end
    return kind_rank[item.kind] or 10
end

local function make_compare_items(kind)
    local kind_rank = {
        [kind.Method] = 1,
        [kind.Function] = 1,
        [kind.Property] = 2,
        [kind.Field] = 3,
        [kind.Variable] = 3,
    }

    return function(a, b)
        local ra, rb = item_rank(a, kind_rank), item_rank(b, kind_rank)
        if ra ~= rb then
            return ra < rb
        end
    end
end

return function(_, opts)
    local kind = require("blink.cmp.types").CompletionItemKind
    local snippet = kind.Snippet

    opts.keymap = opts.keymap or {}
    opts.keymap["<Tab>"] = { "select_next", "fallback" }
    opts.keymap["<S-Tab>"] = { "select_prev", "fallback" }

    opts.sources = vim.tbl_deep_extend("force", opts.sources or {}, {
        default = { "lsp", "path", "buffer" },
        providers = {
            lsp = {
                transform_items = function(_, items)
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
        make_compare_items(kind),
        "sort_text",
        "label",
    }
end
