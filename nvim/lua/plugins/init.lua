local root = vim.fn.stdpath("config") .. "/lua/plugins"

local function load_dir(dir, prefix, result)
	local scanner = vim.loop.fs_scandir(dir)
	if not scanner then
		return
	end

	while true do
		local name, type = vim.loop.fs_scandir_next(scanner)
		if not name then
			break
		end

		local path = dir .. "/" .. name

		if type == "file" then
			-- ignore init.lua
			if name ~= "init.lua" and name:sub(-4) == ".lua" then
				local mod = prefix .. name:gsub("%.lua$", "")
				table.insert(result, require(mod))
			end
		elseif type == "directory" then
			load_dir(path, prefix .. name .. ".", result)
		end
	end
end

local plugins = {}
load_dir(root, "plugins.", plugins)

return plugins
