if vim.fn.executable("fcitx5-remote") == 1 then
    local last_target = nil -- 缓存当前已切换的状态，避免重复 spawn 进程

    local function switch_im(target)
        if last_target == target then
            return
        end
        last_target = target
        vim.fn.jobstart({ "fcitx5-remote", "-s", target }, { detach = true })
    end

    local function in_cn_context()
        local ft = vim.bo.filetype
        if ft == "markdown" or ft == "text" or ft == "gitcommit" then
            return true
        end

        local row, col = unpack(vim.api.nvim_win_get_cursor(0))
        -- 探测光标当前列与前一列（适配刚输入完注释符/引号，以及刚删除注释符的场景）
        local cols = { col, math.max(0, col - 1) }
        for _, c in ipairs(cols) do
            local ok, node = pcall(vim.treesitter.get_node, { pos = { row - 1, c } })
            if ok and node then
                local curr = node
                while curr do
                    local t = curr:type()
                    if t:find("string") or t:find("comment") then
                        return true
                    end
                    curr = curr:parent()
                end
            end
        end
        return false
    end

    local function sync_insert_im()
        local target = in_cn_context() and "rime" or "keyboard-us"
        switch_im(target)
    end

    local group = vim.api.nvim_create_augroup("RimeRealtimeSmartSwitch", { clear = true })

    -- 1. 离开插入模式、命令行或窗口失焦：强制切回英文
    vim.api.nvim_create_autocmd({ "InsertLeave", "CmdlineLeave", "FocusLost" }, {
        group = group,
        callback = function ()
            switch_im("keyboard-us")
        end
    })

    -- 2. 进入插入模式：立即按语境切换
    vim.api.nvim_create_autocmd("InsertEnter", {
        group = group,
        callback = sync_insert_im
    })

    -- 3. 插入模式下文本发生增删（如删掉 #/-- 注释符，或输入 "" 引号）：实时重新评估并切换
    vim.api.nvim_create_autocmd("TextChangedI", {
        group = group,
        callback = function ()
            -- 等待 Treesitter 同步完成当前帧语法树更新后再检测
            vim.schedule(sync_insert_im)
        end
    })

    -- 4. 插入模式下用方向键/鼠标移动光标跨出注释或字符串时也同步切换
    vim.api.nvim_create_autocmd("CursorMovedI", {
        group = group,
        callback = sync_insert_im
    })
end
