local createEnum = require("../createEnum")

return createEnum("ConnectionState", {
	CONNECTED = 0,
	DISCONNECTED = 1,
})