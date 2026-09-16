local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local FireRequest = Remotes:WaitForChild("FireRequest")
local FireEffect = Remotes:WaitForChild("FireEffect")

local tool = script.Parent
local player = Players.LocalPlayer
local mouse = player:GetMouse()

local MAX_RANGE = 500
local FIRE_COOLDOWN = 0.25
local canFire = true

local function drawTracer(origin, hitPosition)
	local distance = (hitPosition - origin).Magnitude

	local part = Instance.new("Part")
	part.Anchored = true
	part.CanCollide = false
	part.Material = Enum.Material.Neon
	part.Color = Color3.new(1, 0.9, 0.3)
	part.Size = Vector3.new(0.1, 0.1, distance)
	part.CFrame = CFrame.new(origin, hitPosition) * CFrame.new(0, 0, -distance / 2)
	part.Parent = workspace

	Debris:AddItem(part, 0.05)
end

local function fire()
	if not canFire then
		return
	end

	local character = tool.Parent
	local handle = tool:FindFirstChild("Handle")
	if not character or not handle or not mouse.Hit then
		return
	end

	canFire = false

	local origin = handle.Position
	local direction = (mouse.Hit.Position - origin).Unit

	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { character }

	local result = workspace:Raycast(origin, direction * MAX_RANGE, raycastParams)
	local hitPosition = result and result.Position or (origin + direction * MAX_RANGE)

	drawTracer(origin, hitPosition)
	FireRequest:FireServer(origin, direction)

	task.delay(FIRE_COOLDOWN, function()
		canFire = true
	end)
end

FireEffect.OnClientEvent:Connect(function(origin, hitPosition)
	drawTracer(origin, hitPosition)
end)

tool.Activated:Connect(fire)
