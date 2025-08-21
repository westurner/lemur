local createEnum = require("../createEnum")

return createEnum("VirtualInputMode", {
	None = 0,
	Recording = 1,
	Playing = 2,
})