local TARGET_NAME = "BreakableTarget"
local RESPAWN_DELAY = 4

local target = workspace:WaitForChild(TARGET_NAME)
local humanoid = target:WaitForChild("Humanoid")

local pieces = {}
local originalCFrames = {}

for _, child in target:GetChildren() do
	if child:IsA("BasePart") then
		table.insert(pieces, child)
		originalCFrames[child] = child.CFrame
	end
end

local function scatterPieces()
	for _, piece in pieces do
		piece.Anchored = false
		piece.AssemblyLinearVelocity = Vector3.new(
			(math.random() - 0.5) * 20,
			math.random(5, 15),
			(math.random() - 0.5) * 20
		)
		piece.AssemblyAngularVelocity = Vector3.new(
			math.random(-10, 10),
			math.random(-10, 10),
			math.random(-10, 10)
		)
	end
end

local function resetPieces()
	for _, piece in pieces do
		piece.AssemblyLinearVelocity = Vector3.zero
		piece.AssemblyAngularVelocity = Vector3.zero
		piece.CFrame = originalCFrames[piece]
		piece.Anchored = true
	end
	humanoid.Health = humanoid.MaxHealth
end

humanoid.Died:Connect(function()
	scatterPieces()
	task.wait(RESPAWN_DELAY)
	resetPieces()
end)
