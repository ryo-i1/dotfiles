local function unwrap_color_command()
    local pattern = [[\v\\(red|blue)\{]]
    local found = vim.fn.search(pattern, "Wc")

    if found == 0 then
        vim.notify([[No \red{} or \blue{} found]], vim.log.levels.INFO)
        return false
    end

    local row, start_col = unpack(vim.api.nvim_win_get_cursor(0))
    local line = vim.api.nvim_get_current_line()
    local command = line:sub(start_col + 1, start_col + 6)
    local prefix_length = command:sub(1, 5) == [[\red{]] and 5 or 6
    local open_col = start_col + prefix_length - 1

    vim.api.nvim_win_set_cursor(0, { row, open_col })
    local close_pos = vim.fn.searchpairpos("{", "", "}", "nW")

    if close_pos[1] == 0 then
        vim.notify("Closing brace not found", vim.log.levels.WARN)
        vim.api.nvim_win_set_cursor(0, { row, start_col })
        return false
    end

    vim.api.nvim_buf_set_text(
        0,
        close_pos[1] - 1,
        close_pos[2] - 1,
        close_pos[1] - 1,
        close_pos[2],
        {}
    )
    vim.api.nvim_buf_set_text(
        0,
        row - 1,
        start_col,
        row - 1,
        start_col + prefix_length,
        {}
    )
    vim.api.nvim_win_set_cursor(0, { row, start_col })
    return true
end

local function unwrap_color_commands()
    for _ = 1, vim.v.count1 do
        if not unwrap_color_command() then
            break
        end
    end
end

vim.keymap.set("n", "<leader>r", [[i\red{}<Esc>]], {
    buffer = true,
    desc = [[Insert \red{}]],
})

vim.keymap.set("x", "<leader>r", [[c\red{<C-r>"}<Esc>]], {
    buffer = true,
    desc = [[Wrap selection with \red{}]],
})

vim.keymap.set("n", "<leader>b", [[i\blue{}<Esc>]], {
    buffer = true,
    desc = [[Insert \blue{}]],
})

vim.keymap.set("x", "<leader>b", [[c\blue{<C-r>"}<Esc>]], {
    buffer = true,
    desc = [[Wrap selection with \blue{}]],
})

vim.keymap.set("n", "<leader>u", unwrap_color_commands, {
    buffer = true,
    desc = "Unwrap LaTeX command",
})
