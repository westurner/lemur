local BaseInstance = require("./BaseInstance")
local FillDirection = require("../Enum/FillDirection")
local HorizontalAlignment = require("../Enum/HorizontalAlignment")
local InstanceProperty = require("../InstanceProperty")
local SortOrder = require("../Enum/SortOrder")
local VerticalAlignment = require("../Enum/VerticalAlignment")
local Vector2 = require("../types/Vector2")

local UIGridStyleLayout = BaseInstance:extend("UIGridStyleLayout")

UIGridStyleLayout.properties.FillDirection = InstanceProperty.enum(FillDirection, {
	getDefault = function()
		return FillDirection.Horizontal
	end,
})

UIGridStyleLayout.properties.HorizontalAlignment = InstanceProperty.enum(HorizontalAlignment, {
	getDefault = function()
		return HorizontalAlignment.Center
	end,
})

UIGridStyleLayout.properties.SortOrder = InstanceProperty.enum(SortOrder, {
	getDefault = function()
		return SortOrder.Name
	end,
})

UIGridStyleLayout.properties.VerticalAlignment = InstanceProperty.enum(VerticalAlignment, {
	getDefault = function()
		return VerticalAlignment.Center
	end,
})

UIGridStyleLayout.properties.AbsoluteContentSize = InstanceProperty.readOnly({
	get = function(self)
		return Vector2.new(0, 0)
	end,
})

return UIGridStyleLayout