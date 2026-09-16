local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local FireRequest = Remotes:WaitForChild("FireRequest")
local FireEffect = Remotes:WaitForChild("FireEffect")

local DAMAGE = 20
local MAX_RANGE = 500
local FIRE_COOLDOWN = 0.25

local lastFireTime = {}

local function isValidDirection(direction)
	return typeof(direction) == "Vector3" and math.abs(direction.Magnitude - 1) < 0.05
end

FireRequest.OnServerEvent:Connect(function(player, origin, direction)
	local character = player.Character
	if not character then
		return
	end

	local tool = character:FindFirstChildOfClass("Tool")
	if not tool or tool.Name ~= "Blaster" then
		return
	end

	if typeof(origin) ~= "Vector3" or not isValidDirection(direction) then
		return
	end

	local now = os.clock()
	if lastFireTime[player] and now - lastFireTime[player] < FIRE_COOLDOWN then
		return
	end
	lastFireTime[player] = now

	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { character }

	local result = workspace:Raycast(origin, direction * MAX_RANGE, raycastParams)
	local hitPosition = origin + direction * MAX_RANGE

	if result then
		hitPosition = result.Position

		local hitCharacter = result.Instance:FindFirstAncestorOfClass("Model")
		local humanoid = hitCharacter and hitCharacter:FindFirstChildOfClass("Humanoid")

		if humanoid and humanoid.Health > 0 and hitCharacter ~= character then
			humanoid:SetAttribute("LastAttacker", player.UserId)
			humanoid:TakeDamage(DAMAGE)
		end
	end

	for _, otherPlayer in Players:GetPlayers() do
		if otherPlayer ~= player then
			FireEffect:FireClient(otherPlayer, origin, hitPosition)
		end
	end
end)
