local null_ls = require "null-ls"

return {
    sources = {
        null_ls.builtins.diagnostics.sqruff,
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.styler,
        null_ls.builtins.formatting.shfmt,
        null_ls.builtins.formatting.mdformat,
        null_ls.builtins.formatting.pretty_php,

        -- null_ls.builtins.formatting.clang_format.with {
        --   extra_args = { "--style=Google" },
        -- },
    },
}
