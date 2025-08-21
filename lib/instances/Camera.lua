local BaseInstance = require("./BaseInstance")
local Vector2 = require("../types/Vector2")
local InstanceProperty = require("../InstanceProperty")

local Camera = BaseInstance:extend("Camera", {
	creatable = true,
})

Camera.properties.ViewportSize = InstanceProperty.normal({
	getDefault = function()
		return Vector2.new(800, 600)
	end,
})

return Camera