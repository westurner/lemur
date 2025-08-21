--[[
	Serves as just a source container right now.
]]

local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local LocalScript = BaseInstance:extend("LocalScript", {
	creatable = true,
})

LocalScript.properties.Source = InstanceProperty.normal({
	getDefault = function()
		return ""
	end,
})

return LocalScript