local UIGridStyleLayout = require("./UIGridStyleLayout")
local InstanceProperty = require("../InstanceProperty")
local UDim = require("../types/UDim")

local UIListLayout = UIGridStyleLayout:extend("UIListLayout", {
	creatable = true,
})

UIListLayout.properties.Padding = InstanceProperty.typed("UDim", {
	getDefault = function()
		return UDim.new()
	end,
})

return UIListLayout