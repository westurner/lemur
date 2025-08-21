local BaseInstance = require("./BaseInstance")
local StarterCharacterScripts = require("./StarterCharacterScripts")
local StarterPlayerScripts = require("./StarterPlayerScripts")

local StarterPlayer = BaseInstance:extend("StarterPlayer")

function StarterPlayer:init(instance)
	StarterCharacterScripts:new().Parent = instance
	StarterPlayerScripts:new().Parent = instance
end

return StarterPlayer
