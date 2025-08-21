local createEnum = require("../createEnum")

return createEnum("MouseBehavior", {
	Default = 0,
	LockCenter = 1,
	LockCurrentPosition = 2,
})