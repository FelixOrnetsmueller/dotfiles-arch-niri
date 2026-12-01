local float = require("ccc.ui.float")
local convert = require("ccc.utils.convert")
local hex = require("ccc.utils.hex")
local utils = require("ccc.utils")
local M = {}

function M.new()
    local ui = float.new()
    local marks = {}
    local prefix = "ColorPicker" .. ui.ns_id .. "_"

    -- Keep extmarks and their highlight groups stable across frames. The
    -- upstream renderer clears all highlights on every key press; changing
    -- highlight namespaces also leaves overlapping marks in the buffer.
    function ui:highlight(width)
        local opts = require("ccc.config").options
        local input = self.color:input()
        local used = {}
        local function paint(key, row, first, last, style)
            local group = prefix .. key
            vim.api.nvim_set_hl(0, group, style)
            marks[key] = vim.api.nvim_buf_set_extmark(self.bufnr, self.ns_id, row, first, {
                id = marks[key],
                end_row = row,
                end_col = last,
                hl_group = group,
                priority = 200,
                strict = false,
            })
            used[key] = true
        end
        local function slider(row, index, value, min, max, color_at)
            local point = utils.clamp(utils.round((value - min) / (max - min) * opts.bar_len), 1, opts.bar_len)
            local col = #input.bar_name[1] + 10
            for j = 1, opts.bar_len do
                local color = color_at((j - 0.5) / opts.bar_len)
                local char = j == point and opts.point_char or opts.bar_char
                local style = { fg = color, bg = color }
                if j == point then
                    local r, g, b = convert.rgb_format(hex.parse(color))
                    style = { fg = utils.is_bright_RGB(r, g, b) and "#000000" or "#ffffff", bg = color }
                end
                paint("bar" .. index .. "_" .. j, row, col, col + #char, style)
                col = col + #char
            end
        end

        local values = input:get()
        for i, value in ipairs(values) do
            slider(i, i, value, input.min[i], input.max[i], function(t)
                local sample = { unpack(values) }
                sample[i] = input.min[i] + t * (input.max[i] - input.min[i])
                if input.name == "HSV" and i == 1 then
                    -- Always show a full rainbow, even when picking white,
                    -- black or a desaturated color.
                    sample = { t * 360, 1, 1 }
                elseif input.name == "HSL" and i == 1 then
                    sample = { t * 360, 1, 0.5 }
                end
                return hex.stringify(input.to_rgb(sample))
            end)
        end
        local row = #values + 1
        local alpha = self.color.alpha:get()
        if alpha then
            slider(row, "alpha", alpha, 0, 1, function(t)
                return self.color.alpha:hex(t)
            end)
            row = row + 1
        end
        local _, before_start, before_end, after_start, after_end = opts.output_line(self.before_color, self.color, width)
        paint("before", row, before_start, before_end, { fg = self.before_color:hex() })
        paint("after", row, after_start, after_end, { fg = self.color:hex() })
        if self.show_prev_colors then
            for i, color in ipairs(self.prev_colors:get_all()) do
                paint("history" .. i, row + 1, (i - 1) * 8, (i - 1) * 8 + 7, { fg = color:hex() })
            end
        end
        for key, id in pairs(marks) do
            if not used[key] then
                vim.api.nvim_buf_del_extmark(self.bufnr, self.ns_id, id)
                marks[key] = nil
            end
        end
        local normal = vim.api.nvim_get_hl(0, { name = "CccFloatNormal", link = false })
        local border = vim.api.nvim_get_hl(0, { name = "CccFloatBorder", link = false })
        vim.api.nvim_set_hl(self.ns_id, "Normal", normal)
        vim.api.nvim_set_hl(self.ns_id, "NormalFloat", normal)
        vim.api.nvim_set_hl(self.ns_id, "EndOfBuffer", normal)
        vim.api.nvim_set_hl(self.ns_id, "FloatBorder", border)
    end

    local original_open = ui.open
    function ui:open(color, prev_colors)
        -- Extmark IDs belong to a buffer, so start fresh when reopening.
        if not self.winid or not vim.api.nvim_win_is_valid(self.winid) then
            marks = {}
        end
        original_open(self, color, prev_colors)
    end

    return ui
end

return M
