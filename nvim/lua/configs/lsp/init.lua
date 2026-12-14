local servers = require "configs.lsp.servers"
local jdtls = require "configs.lsp.jdtls"
local null_ls = require "configs.lsp.null-ls"

local M = {}

function M.mason_packages()
    local pkgs = {}
    for _, cfg in pairs(servers) do
        if cfg.mason then
            vim.list_extend(pkgs, cfg.mason)
        end
    end
    vim.list_extend(pkgs, jdtls.mason_packages)
    vim.list_extend(pkgs, null_ls.mason_packages())
    return pkgs
end

function M.setup()
    require("nvchad.configs.lspconfig").defaults()
    vim.diagnostic.config { severity_sort = true }

    for name, cfg in pairs(servers) do
        local lsp_cfg = vim.tbl_extend("force", {}, cfg)
        lsp_cfg.mason = nil
        if next(lsp_cfg) ~= nil then
            vim.lsp.config(name, lsp_cfg)
        end
    end

    require("lsp_toggle").setup(vim.tbl_keys(servers), {
        disabled = { pyrefly = true, ty = true, zuban = true },
    })

    vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
        callback = function(args)
            local client = vim.lsp.get_client_by_id(args.data.client_id)
            if not client then
                return
            end

            -- basedpyright owns hover, so ruff's copy is redundant.
            if client.name == "ruff" then
                client.server_capabilities.hoverProvider = false
            end

            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
                buffer = args.buf,
                desc = "Code actions",
            })
        end,
    })

    jdtls.setup()
end

return M
