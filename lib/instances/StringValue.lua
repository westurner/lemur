local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local StringValue = BaseInstance:extend("StringValue", {
	creatable = true,
})

StringValue.properties.Value = InstanceProperty.normal({
	getDefault = function()
		return ""
	end,
})

function StringValue:init(instance)
	instance.Name = "Value"
end

return StringValue