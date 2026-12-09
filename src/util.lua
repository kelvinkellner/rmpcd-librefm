local M = {}
---@param value MetadataValue|nil
---@return string|nil
M.first_tag = function(value)
	if value == nil or value:first() == "" then
		return nil
	end
	return value:first()
end
---@param tbl table
---@return string urlencoded string
M.urlencode_table = function(tbl)
    local function urlencode(str)
        if str == nil then return "" end
        str = tostring(str)
        str = str:gsub("\n", "\r\n")
        str = str:gsub("([^%w%-._~])", function(c) return string.format("%%%02X", string.byte(c)) end)
        return str
    end

    local parts = {}
    for k, v in pairs(tbl) do
        table.insert(parts, urlencode(k) .. "=" .. urlencode(v))
    end
    table.sort(parts)
    return table.concat(parts, "&")
end

return M
