local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")
local LocalizationService = BaseInstance:extend("LocalizationService")

LocalizationService.properties.SystemLocaleId = InstanceProperty.readOnly({
	getDefault = function()
		return "en-us"
	end,
})

LocalizationService.properties.RobloxLocaleId = InstanceProperty.readOnly({
	getDefault = function()
		return "en-us"
	end,
})

return LocalizationService