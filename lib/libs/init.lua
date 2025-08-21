local names = {
	"bit32",
	"math",
	"string",
	"debug",
}

local libs = {}

for _, name in ipairs(names) do
	libs[name] = require("./" .. name)
end

return libs
