return {
    basedpyright = {
        mason = { "basedpyright" },
        -- Pin the workspace root to the monorepo so sub-package pyproject.toml's
        -- don't steal it.
        root_markers = { "uv.lock", "docker-compose.yml", ".git" },
        settings = {
            basedpyright = {
                analysis = {
                    autoSearchPaths = true,
                    useLibraryCodeForTypes = true,
                    diagnosticMode = "openFilesOnly",
                    typeCheckingMode = "standard",
                    autoImportCompletions = false,
                },
                disableOrganizeImports = true,
            },
        },
    },
    ruff = {
        mason = { "ruff" },
        on_attach = function(client)
            -- Ruff doesn't always advertise code actions even though it supports them.
            client.server_capabilities.codeActionProvider = true
        end,
        init_options = {
            settings = {
                logLevel = "info",
                lint = { enable = false },
            },
        },
    },
    pyrefly = {
        cmd = { "pyrefly", "lsp" },
        filetypes = { "python" },
        root_markers = { "pyrefly.toml", "pyproject.toml", "uv.lock", ".git" },
        init_options = {
            analysis = {
                showHoverGoToLinks = false,
            },
        },
    },
    ty = {
        cmd = { "ty", "server" },
        filetypes = { "python" },
        root_markers = { "ty.toml", "pyproject.toml", "uv.lock", ".git" },
    },
    --
    bashls = {
        mason = { "bash-language-server", "shellcheck", "shfmt" },
    },
    clangd = {
        mason = { "clangd" },
        on_attach = function(client)
            client.server_capabilities.signatureHelpProvider = false
        end,
    },
    docker_language_server = {
        mason = { "docker-language-server" },
        cmd = { "docker-language-server", "start", "--stdio" },
        filetypes = { "dockerfile", "yaml.docker-compose" },
        root_markers = {
            "Dockerfile",
            "docker-compose.yml",
            "docker-compose.yaml",
            "compose.yml",
            "compose.yaml",
        },
        -- The server expects languageId "dockercompose" for Compose files.
        get_language_id = function(_, filetype)
            if filetype == "yaml.docker-compose" then
                return "dockercompose"
            end
            return filetype
        end,
    },
    lua_ls = {
        mason = { "lua-language-server" },
        on_init = function(client)
            if client.workspace_folders then
                local path = client.workspace_folders[1].name
                if
                    path ~= vim.fn.stdpath "config"
                    and (
                        vim.uv.fs_stat(path .. "/.luarc.json")
                        or vim.uv.fs_stat(path .. "/.luarc.jsonc")
                    )
                then
                    return
                end
            end

            client.config.settings.Lua =
                vim.tbl_deep_extend("force", client.config.settings.Lua, {
                    runtime = {
                        version = "LuaJIT",
                        path = { "lua/?.lua", "lua/?/init.lua" },
                    },
                    workspace = {
                        checkThirdParty = false,
                        library = { vim.env.VIMRUNTIME },
                    },
                })
        end,
    },
    html = { mason = { "html-lsp" } },
    cssls = { mason = { "css-lsp" } },
    vtsls = { mason = { "vtsls" } },
    jsonls = { mason = { "json-lsp" } },
    just = { mason = { "just-lsp" } },
    zls = { mason = { "zls" } },
    markdown_oxide = { mason = { "markdown-oxide" } },
}
