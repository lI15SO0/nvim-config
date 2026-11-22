local M = {}

---@class executable_file_name_config
---@field file_ext_name string?
---@field features string[]?

--- Add file_ext_name if has features.
--- Default behave was add ".exe" when has Win32 feature.
---@param path_to_cmd string
---@param config executable_file_name_config?
---@return string executable_file_name
function M.executable_file_name(path_to_cmd,config)
	if config == nil then
		config = {file_ext_name = '.exe', features = {'win32'}}
	end

	for _, f in pairs(config.features) do
		if not vim.fn.has(f) then
			return path_to_cmd
		end
	end

	return path_to_cmd .. config.file_ext_name
end

return M
