local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")
local Signal = require("../Signal")
local MouseBehavior = require("../Enum/MouseBehavior")
local Platform = require("../Enum/Platform")

local UserInputService = BaseInstance:extend("UserInputService")

function UserInputService.prototype:GetPlatform()
	return Platform.Windows
end

UserInputService.properties.InputBegan = InstanceProperty.readOnly({
	getDefault = function()
		return Signal.new()
	end,
})

UserInputService.properties.InputChanged = InstanceProperty.readOnly({
	getDefault = function()
		return Signal.new()
	end,
})

UserInputService.properties.MouseBehavior = InstanceProperty.normal({
	getDefault = function()
		return MouseBehavior.Default
	end
})

return UserInputService