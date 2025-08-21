local names = {
	"delay",
	"spawn",
	"wait",
}

local taskFunctions = {}

for _, name in ipairs(names) do
	taskFunctions[name] = require("./" .. name)
end

return taskFunctions