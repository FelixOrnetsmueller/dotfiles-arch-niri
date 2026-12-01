vim.keymap.set('n', '<leader>er', function()
    local csproj_files = vim.fn.glob(vim.fn.getcwd() .. '/**/*.csproj', false, true)
    if #csproj_files == 0 then
        vim.notify('Kein .csproj gefunden!', vim.log.levels.ERROR)
        return
    end
    local project_dir = vim.fn.fnamemodify(csproj_files[1], ':h')
    vim.cmd('split | terminal dotnet run --project ' .. vim.fn.shellescape(project_dir))
end, { desc = 'dotnet run' })

vim.keymap.set('n', '<leader>et', '<cmd>Dotnet testrunner<cr>', { desc = 'Dotnet Testrunner' })

local function run_dotnet_coverage()
    local client = require('easy-dotnet.rpc.rpc').global_rpc_client
    local cwd = vim.fn.getcwd()

    local function coverage_reports()
        return vim.fn.globpath(cwd, '**/TestResults/*/coverage.cobertura.xml', false, true)
    end

    client:initialize(function()
        client.workspace:test_solution({
            test_args = '--collect:"XPlat Code Coverage"',
        })

        local coverage_job
        local function wait_for_coverage()
            if not coverage_job then
                for _, tab in ipairs(require('easy-dotnet.terminal.manager').get_all()) do
                    if tab.owned_by == 'server'
                        and tab.last_status == 'running'
                        and (tab.full_args or ''):find('XPlat Code Coverage', 1, true) then
                        coverage_job = tab
                        break
                    end
                end
            end

            if coverage_job and coverage_job.last_status == 'finished' then
                local report
                local newest_mtime = -1
                for _, path in ipairs(coverage_reports()) do
                    local mtime = vim.fn.getftime(path)
                    if mtime > newest_mtime then
                        report = path
                        newest_mtime = mtime
                    end
                end

                if not report then
                    vim.notify('Coverage run finished, but no Cobertura report was found', vim.log.levels.WARN)
                    return
                end

                local reportgenerator = vim.fn.exepath('reportgenerator')
                if reportgenerator == '' then
                    vim.notify(
                        'ReportGenerator is required to convert Cobertura to LCOV. Install it with: dotnet tool install -g dotnet-reportgenerator-globaltool',
                        vim.log.levels.ERROR
                    )
                    return
                end

                local lcov_dir = vim.fs.joinpath(cwd, 'coverage')
                local lcov_file = vim.fs.joinpath(lcov_dir, 'lcov.info')
                local reports = coverage_reports()
                local report_args = '-reports:' .. table.concat(reports, ';')
                vim.fn.mkdir(lcov_dir, 'p')
                vim.system({
                    reportgenerator,
                    report_args,
                    '-reporttypes:lcov',
                    '-targetdir:' .. lcov_dir,
                }, { cwd = cwd, text = true }, function(result)
                    vim.schedule(function()
                        if result.code ~= 0 then
                            vim.notify(
                                'ReportGenerator failed: ' .. (result.stderr ~= '' and result.stderr or result.stdout),
                                vim.log.levels.ERROR
                            )
                            return
                        end

                        if vim.fn.filereadable(lcov_file) ~= 1 then
                            vim.notify('ReportGenerator finished, but coverage/lcov.info was not created', vim.log.levels.ERROR)
                            return
                        end

                        require('coverage').load_lcov(lcov_file, true)
                        vim.notify('Loaded .NET coverage from coverage/lcov.info')
                    end)
                end)
                return
            end

            vim.defer_fn(wait_for_coverage, 100)
        end

        vim.defer_fn(wait_for_coverage, 100)
    end)
end

vim.api.nvim_create_user_command('DotnetCoverage', run_dotnet_coverage, {
    desc = 'Run .NET solution tests with XPlat code coverage',
})

vim.keymap.set('n', '<leader>ec', run_dotnet_coverage, {
    desc = 'Run tests with code coverage',
})

vim.keymap.set('n', '<leader>ds', function()
    vim.cmd('Dotnet debug')
end, { desc = 'Debug .NET project' })
