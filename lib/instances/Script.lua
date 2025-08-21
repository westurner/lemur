--[[
	Serves as just a source container right now.
]]

local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local Script = BaseInstance:extend("Script", {
	creatable = true,
})

Script.properties.Source = InstanceProperty.normal({
	getDefault = function()
		return ""
	end,
})

return Script