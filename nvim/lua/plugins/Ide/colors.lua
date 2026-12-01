return {
    "uga-rosa/ccc.nvim",
    config = function()
        local ccc = require("ccc")
        local mapping = ccc.mapping
        local transparent = {
            parse_color = function(_, text, start)
                local first, last = text:lower():find("%f[%w_]transparent%f[^%w_]", start or 1)
                if first then
                    return first, last, { 0, 0, 0 }, 0
                end
            end,
        }

        vim.opt.termguicolors = true

        ccc.setup({
            default_color = "#7aa2c7",
            bar_len = 40,
            -- Background-colored cells avoid transient gray block glyphs.
            bar_char = " ",
            point_char = "│",
            -- Keep the marker's background filled with the slider gradient.
            empty_point_bg = false,
            point_color = "",
            ui = require("color_picker_ui"),
            win_opts = {
                relative = "cursor",
                row = 1,
                col = 0,
                border = "rounded",
                title = " Color picker ",
                title_pos = "center",
            },
            -- Hue, saturation and brightness are easier to explore than RGB.
            inputs = { ccc.input.hsv, ccc.input.rgb, ccc.input.hsl },
            outputs = {
                ccc.output.hex, ccc.output.hex_short,
                ccc.output.css_rgb, ccc.output.css_hsl, ccc.output.css_hwb,
                ccc.output.css_lab, ccc.output.css_lch,
                ccc.output.css_oklab, ccc.output.css_oklch,
            },
            pickers = {
                ccc.picker.hex,
                ccc.picker.css_rgb, ccc.picker.css_hsl, ccc.picker.css_hwb,
                ccc.picker.css_lab, ccc.picker.css_lch,
                ccc.picker.css_oklab, ccc.picker.css_oklch,
                ccc.picker.css_name,
                transparent,
            },
            recognize = {
                output = true,
                pattern = { [transparent] = { ccc.input.rgb, ccc.output.css_rgb } },
            },
            highlight_mode = "virtual",
            virtual_symbol = "■ ",
            virtual_pos = "inline-left",
            highlighter = {
                auto_enable = true,
                excludes = { "lazy", "help", "neo-tree", "ccc-ui", "TelescopePrompt" },
            },
            mappings = {
                ["<Esc>"] = mapping.quit,
                ["<Left>"] = mapping.decrease1,
                ["<Right>"] = mapping.increase1,
                ["<S-Left>"] = mapping.decrease10,
                ["<S-Right>"] = mapping.increase10,
                ["<Up>"] = function() vim.cmd("normal! k") end,
                ["<Down>"] = function() vim.cmd("normal! j") end,
                ["<Tab>"] = mapping.cycle_input_mode,
            },
        })

        local function picker_highlights()
            vim.api.nvim_set_hl(0, "CccFloatNormal", { link = "NormalFloat" })
            vim.api.nvim_set_hl(0, "CccFloatBorder", { link = "FloatBorder" })
        end
        picker_highlights()
        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("ColorPickerTheme", { clear = true }),
            callback = picker_highlights,
        })

        vim.keymap.set("n", "<leader>cp", "<Cmd>CccPick<CR>", {
            desc = "Pick or edit color",
            silent = true,
        })
        vim.keymap.set("n", "<leader>cc", "<Cmd>CccConvert<CR>", {
            desc = "Convert color format",
            silent = true,
        })
        vim.keymap.set("n", "<leader>ct", "<Cmd>CccHighlighterToggle<CR>", {
            desc = "Toggle color swatches",
            silent = true,
        })
        vim.keymap.set("n", "<leader>ch", "<Cmd>help ccc-key-mapping<CR>", {
            desc = "Color picker help",
            silent = true,
        })
    end,
}
