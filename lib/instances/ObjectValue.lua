local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local ObjectValue = BaseInstance:extend("ObjectValue", {
	creatable = true,
})

ObjectValue.properties.Value = InstanceProperty.normal({})

function ObjectValue:init(instance)
	instance.Name = "Value"
end

return ObjectValue