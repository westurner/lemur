local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local NumberValue = BaseInstance:extend("NumberValue", {
	creatable = true,
})

NumberValue.properties.Value = InstanceProperty.normal({
	getDefault = function()
		return 0
	end,
})

function NumberValue:init(instance)
	instance.Name = "Value"
end

return NumberValue