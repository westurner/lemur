local BaseInstance = require("./BaseInstance")
local InstanceProperty = require("../InstanceProperty")
local Player = require("./Player")

local Players = BaseInstance:extend("Players")

Players.properties.LocalPlayer = InstanceProperty.normal({
	getDefault = function()
		return Player:new()
	end,
})

function Players.prototype:GetPlayerFromCharacter()
	return nil
end

return Players