--local baste = require((...) .. ".baste")
local baste = require('./baste')

--local currentFile = "_src/lemur/lib/init.lua"
-- local Habitat = baste.import(currentFile)("./Habitat")
-- local Instance = baste.import(currentFile)("./Instance")
local Habitat = require("./Habitat")
local Instance = require("./Instance")

return {
	Habitat = Habitat,
	Instance = Instance,
}