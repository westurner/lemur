local Signal = require("../Signal")
local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local RunService = BaseInstance:extend("RunService")

function RunService:init(instance)
	instance.Name = "Run Service"
end

RunService.properties.Heartbeat = InstanceProperty.readOnly({
	getDefault = Signal.new,
})

RunService.properties.RenderStepped = InstanceProperty.readOnly({
	getDefault = Signal.new,
})

function RunService.prototype:IsServer()
	return false -- TODO: You should be able to customize this option (#115)
end

function RunService.prototype:IsStudio()
	return false
end

return RunService
