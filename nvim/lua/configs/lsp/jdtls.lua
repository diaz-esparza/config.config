local M = {}

M.mason_packages = { "jdtls" }

function M.setup()
    -- Java uses nvim-jdtls instead of the built-in client.
    vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function()
            local jdtls = require "jdtls"
            local root_dir = require("jdtls.setup").find_root { "gradlew", ".git", "mvnw" }
            local workspace_dir = vim.fn.stdpath "data"
                .. "/jdtls-workspace/"
                .. vim.fn.fnamemodify(root_dir, ":p:h:t")

            jdtls.start_or_attach {
                cmd = {
                    vim.fn.stdpath "data" .. "/mason/bin/jdtls",
                    "-data",
                    workspace_dir,
                },
                root_dir = root_dir,
                on_attach = function(client)
                    -- jdtls doesn't always advertise code actions, but it supports them.
                    client.server_capabilities.codeActionProvider = true
                end,
            }

            vim.opt_local.shiftwidth = 2
        end,
    })
end

return M
