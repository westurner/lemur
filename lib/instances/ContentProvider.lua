local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")
local ContentProvider = BaseInstance:extend("ContentProvider")

ContentProvider.properties.BaseUrl = InstanceProperty.normal({
	getDefault = function()
		return "https://www.roblox.com/"
	end,
})

return ContentProvider