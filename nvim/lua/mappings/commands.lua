local aliases = {
    W = "w",
    Wq = "wq",
    WQ = "wq",
    WQa = "wqa",
    WQA = "wqa",
    Wqa = "wqa",
    Q = "q",
    Qa = "qa",
    QA = "qa",
}

for name, target in pairs(aliases) do
    vim.api.nvim_create_user_command(name, target, {})
end

vim.cmd "cabbrev w+ w"
vim.api.nvim_create_user_command("WK", "WhichKey", {})

vim.api.nvim_create_user_command("LspRestart", function(opts)
    local names = {}
    if #opts.fargs > 0 then
        names = opts.fargs
    else
        local seen = {}
        for _, client in ipairs(vim.lsp.get_clients()) do
            if not seen[client.name] then
                seen[client.name] = true
                table.insert(names, client.name)
            end
        end
    end

    for _, name in ipairs(names) do
        vim.lsp.enable(name, false)
        vim.lsp.enable(name, true)
    end
end, {
    nargs = "*",
    desc = "Restart all (or specified) LSP servers",
})
