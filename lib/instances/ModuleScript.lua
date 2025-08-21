local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local ModuleScript = BaseInstance:extend("ModuleScript", {
	creatable = true,
})

ModuleScript.properties.Source = InstanceProperty.normal({
	getDefault = function()
		return ""
	end,
})

return ModuleScript