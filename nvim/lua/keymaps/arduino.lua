vim.keymap.set('n', '<leader>aa', function()
    local sketch_dir = vim.fn.getcwd()
    local port = vim.g.arduino_port or '/dev/ttyACM0'
    local fqbn = 'arduino:avr:mega'

    -- Compile-Fenster öffnen
    vim.cmd('split')
    local compile_win = vim.api.nvim_get_current_win()
    local compile_buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_win_set_buf(compile_win, compile_buf)
    vim.api.nvim_buf_set_name(compile_buf, '[Arduino Compile]')

    vim.fn.termopen(string.format('arduino-cli compile --fqbn %s %s', fqbn, vim.fn.shellescape(sketch_dir)), {
        on_exit = function(_, compile_exit)
            vim.schedule(function()
                if compile_exit ~= 0 then
                    -- Fehler beim Compilen → Fenster offen lassen, nichts uploaden
                    return
                end

                -- Compile OK → Compile-Fenster schließen
                if vim.api.nvim_win_is_valid(compile_win) then
                    vim.api.nvim_win_close(compile_win, true)
                end

                -- Upload-Fenster öffnen
                vim.cmd('split')
                local upload_win = vim.api.nvim_get_current_win()
                local upload_buf = vim.api.nvim_create_buf(false, true)
                vim.api.nvim_win_set_buf(upload_win, upload_buf)
                vim.api.nvim_buf_set_name(upload_buf, '[Arduino Upload]')

                vim.fn.termopen(
                    string.format('arduino-cli upload -p %s --fqbn %s %s', port, fqbn, vim.fn.shellescape(sketch_dir)),
                    {
                        on_exit = function(_, upload_exit)
                            vim.schedule(function()
                                if upload_exit ~= 0 then
                                    -- Fehler beim Uploaden → Fenster offen lassen
                                    vim.notify(
                                        'Arduino Upload FEHLER (exit ' .. upload_exit .. ') – Fenster bleibt offen.',
                                        vim.log.levels.ERROR
                                    )
                                    return
                                end

                                -- Upload OK → Upload-Fenster schließen
                                vim.notify('Arduino Upload erfolgreich!', vim.log.levels.INFO)
                                if vim.api.nvim_win_is_valid(upload_win) then
                                    vim.api.nvim_win_close(upload_win, true)
                                end
                            end)
                        end,
                    }
                )
            end)
        end,
    })
end, { desc = 'Arduino Compile → Upload' })

vim.keymap.set('n', '<leader>ac', function()
    local sketch_dir = vim.fn.getcwd()
    if vim.fn.executable('arduino-cli') == 0 then
        vim.notify('arduino-cli nicht gefunden!', vim.log.levels.ERROR)
        return
    end
    vim.cmd('split | terminal arduino-cli compile --fqbn arduino:avr:mega ' .. vim.fn.shellescape(sketch_dir))
end, { desc = 'Arduino Compile' })

vim.keymap.set('n', '<leader>au', function()
    local sketch_dir = vim.fn.getcwd()
    local port = vim.g.arduino_port or '/dev/ttyACM0'
    vim.cmd(
        'split | terminal arduino-cli upload -p ' .. port .. '--fqbn arduino:avr:mega' .. vim.fn.shellescape(sketch_dir)
    )
end, { desc = 'Arduino Upload' })

vim.keymap.set('n', '<leader>ab', function()
    vim.cmd('split | terminal arduino-cli board list')
end, { desc = 'Arduino Board List' })

-- Aktive Monitor Job-IDs speichern
local arduino_monitor_jobs = {}

vim.keymap.set('n', '<leader>am', function()
    local port = vim.g.arduino_port or '/dev/ttyACM0'

    -- Alle laufenden Monitor-Sessions beenden
    for _, job_id in ipairs(arduino_monitor_jobs) do
        vim.fn.jobstop(job_id)
    end
    arduino_monitor_jobs = {}

    -- Neuen Monitor starten
    vim.cmd('split | terminal arduino-cli monitor -p ' .. port)

    -- Job-ID des neuen Terminals merken
    local job_id = vim.b.terminal_job_id
    if job_id then
        table.insert(arduino_monitor_jobs, job_id)
    end
end, { desc = 'Arduino Serial Monitor' })

vim.keymap.set('n', '<leader>al', function()
    vim.ui.input({ prompt = 'Library search: ' }, function(input)
        if input == nil or input == '' then
            return
        end
        vim.cmd('split | terminal arduino-cli lib search ' .. vim.fn.shellescape(input))
    end)
end, { desc = 'Arduino Library Search' })

vim.keymap.set('n', '<leader>aC', function()
    vim.cmd('split | terminal arduino-cli core update-index')
end, { desc = 'Arduino Core Update' })
