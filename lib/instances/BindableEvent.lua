local Signal = require("../Signal")
local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local BindableEvent = BaseInstance:extend("BindableEvent", {
	creatable = true,
})

BindableEvent.properties.Event = InstanceProperty.readOnly({
	getDefault = Signal.new,
})

function BindableEvent.prototype:Fire(...)
	self.Event:Fire(...)
end

return BindableEvent