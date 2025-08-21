local BaseInstance = require("./BaseInstance")

local AnalyticsService = require("./AnalyticsService")
local ContentProvider = require("./ContentProvider")
local CoreGui = require("./CoreGui")
local ContextActionService = require("./ContextActionService")
local CorePackages = require("./CorePackages")
local CreatorType = require("../Enum/CreatorType")
local GuiService = require("./GuiService")
local HttpRbxApiService = require("./HttpRbxApiService")
local HttpService = require("./HttpService")
local InsertService = require("./InsertService")
local InstanceProperty = require("../InstanceProperty")
local LocalizationService = require("./LocalizationService")
local MarketplaceService = require("./MarketplaceService")
local NotificationService = require("./NotificationService")
local Players = require("./Players")
local ReplicatedFirst = require("./ReplicatedFirst")
local ReplicatedStorage = require("./ReplicatedStorage")
local RunService = require("./RunService")
local ServerScriptService = require("./ServerScriptService")
local ServerStorage = require("./ServerStorage")
local StarterPlayer = require("./StarterPlayer")
local Stats = require("./Stats")
local TestService = require("./TestService")
local TextService = require("./TextService")
local TweenService = require("./TweenService")
local UserInputService = require("./UserInputService")
local VirtualInputManager = require("./VirtualInputManager")
local Workspace = require("./Workspace")

local Game = BaseInstance:extend("DataModel")

function Game:init(instance)
	AnalyticsService:new().Parent = instance
	ContentProvider:new().Parent = instance
	CoreGui:new().Parent = instance
	CorePackages:new().Parent = instance
	ContextActionService:new().Parent = instance
	GuiService:new().Parent = instance
	HttpRbxApiService:new().Parent = instance
	HttpService:new().Parent = instance
	InsertService:new().Parent = instance
	LocalizationService:new().Parent = instance
	MarketplaceService:new().Parent = instance
	NotificationService:new().Parent = instance
	Players:new().Parent = instance
	ReplicatedFirst:new().Parent = instance
	ReplicatedStorage:new().Parent = instance
	RunService:new().Parent = instance
	ServerScriptService:new().Parent = instance
	ServerStorage:new().Parent = instance
	StarterPlayer:new().Parent = instance
	Stats:new().Parent = instance
	TestService:new().Parent = instance
	TextService:new().Parent = instance
	TweenService:new().Parent = instance
	UserInputService:new().Parent = instance
	VirtualInputManager:new().Parent = instance
	Workspace:new().Parent = instance
end

function Game.prototype:GetService(serviceName)
	local service = self:FindFirstChildOfClass(serviceName)

	if service then
		return service
	end

	-- TODO: Load the service if possible?

	error(string.format("Cannot get service %q", tostring(serviceName)), 2)
end

Game.properties.CreatorId = InstanceProperty.readOnly({
	getDefault = function()
		return 0
	end,
})

Game.properties.CreatorType = InstanceProperty.readOnly({
	getDefault = function()
		return CreatorType.User
	end,
})

Game.properties.GameId = InstanceProperty.readOnly({
	getDefault = function()
		return 0
	end,
})

Game.properties.JobId = InstanceProperty.readOnly({
	getDefault = function()
		return ""
	end,
})

Game.properties.PlaceId = InstanceProperty.readOnly({
	getDefault = function()
		return 0
	end,
})

Game.properties.PlaceVersion = InstanceProperty.readOnly({
	getDefault = function()
		return 0
	end,
})

Game.properties.VIPServerId = InstanceProperty.readOnly({
	getDefault = function()
		return ""
	end,
})

Game.properties.VIPServerOwnerId = InstanceProperty.readOnly({
	getDefault = function()
		return 0
	end,
})

return Game