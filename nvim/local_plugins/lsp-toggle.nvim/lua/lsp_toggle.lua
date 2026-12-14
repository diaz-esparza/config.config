-- Minimal, language-agnostic per-project LSP toggle.
--
-- Note — Python/FastAPI tools better run in CI than as an editor LSP:
--   - Pysa (Meta): cross-function taint analysis (Pyre-based)
--   - Semgrep: pattern + taint SAST (p/python, p/fastapi, p/owasp-top-ten)
--   - Skylos: FastAPI/Starlette security scanner (SSRF, FileResponse, SQLi)
--   - CodeQL: full interprocedural dataflow / taint queries
--   - Bandit: AST security checks (prefer Ruff's `S` ruleset locally)

local M = {}

local servers = {}
local state_path = vim.fn.stdpath "state" .. "/lsp_toggle.json"

local function project_root()
    local cwd = vim.fn.getcwd()
    return vim.fs.root(cwd, { ".git" }) or cwd
end

local function read_state()
    local ok, lines = pcall(vim.fn.readfile, state_path)
    if not ok or #lines == 0 then
        return {}
    end
    local dec_ok, data = pcall(vim.json.decode, table.concat(lines, "\n"))
    return (dec_ok and type(data) == "table") and data or {}
end

local function write_state(data)
    vim.fn.mkdir(vim.fn.fnamemodify(state_path, ":h"), "p")
    vim.fn.writefile({ vim.json.encode(data) }, state_path)
end

function M.toggle(name)
    local enable = not vim.lsp.is_enabled(name)
    vim.lsp.enable(name, enable)

    local root = project_root()
    local state = read_state()
    state[root] = state[root] or {}
    state[root][name] = enable
    write_state(state)

    vim.notify(("%s %s"):format(name, enable and "enabled" or "disabled"), vim.log.levels.INFO, {
        title = "LSP",
    })
end

function M.pick()
    local ft = vim.bo.filetype
    local matching = vim.tbl_filter(function(name)
        local cfg = vim.lsp.config[name]
        local fts = cfg and cfg.filetypes
        return fts and vim.tbl_contains(fts, ft)
    end, servers)
    local pool = #matching > 0 and matching or servers

    vim.ui.select(pool, {
        prompt = "Toggle LSP" .. (#matching > 0 and (" (" .. ft .. ")") or ""),
        format_item = function(name)
            return ("[%s] %s"):format(vim.lsp.is_enabled(name) and "on " or "off", name)
        end,
    }, function(choice)
        if choice then
            M.toggle(choice)
        end
    end)
end

function M.setup(list, opts)
    servers = vim.deepcopy(list or {})
    table.sort(servers)

    local disabled = (opts and opts.disabled) or {}
    local saved = read_state()[project_root()] or {}
    for _, name in ipairs(servers) do
        local enable = saved[name]
        if enable == nil then
            enable = not disabled[name]
        end
        vim.lsp.enable(name, enable)
    end

    vim.api.nvim_create_user_command("LspToggle", function(cmd)
        if cmd.args ~= "" then
            M.toggle(cmd.args)
        else
            M.pick()
        end
    end, {
        nargs = "?",
        complete = function(arg_lead)
            return vim.tbl_filter(function(name)
                return vim.startswith(name, arg_lead)
            end, servers)
        end,
        desc = "Toggle an LSP server (persisted per project)",
    })
end

return M
