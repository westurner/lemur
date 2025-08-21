local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")

local ParticleEffect = BaseInstance:extend("ParticleEffect", {
	creatable = true,
})

ParticleEffect.properties.Enabled = InstanceProperty.normal({
	getDefault = function()
		return true
	end,
})

return ParticleEffect