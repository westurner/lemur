local names = {
	"typeof",
	"warn",
	"tick",
}

local functions = {}

for _, name in ipairs(names) do
	functions[name] = require("./" .. name)
end

return functions