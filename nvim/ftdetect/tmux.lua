vim.filetype.add {
    extension = {
        tmux = "tmux",
    },
    pattern = {
        [".*%.tmux%.conf"] = "tmux",
    },
}
