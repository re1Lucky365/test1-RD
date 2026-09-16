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

-- Floating health bar so hits are visible immediately, since this target has no other feedback.
local topBlock = target:FindFirstChild("Block4")

local billboard = Instance.new("BillboardGui")
billboard.Name = "TargetHealthBar"
billboard.Size = UDim2.new(0, 100, 0, 12)
billboard.StudsOffset = Vector3.new(0, 2, 0)
billboard.AlwaysOnTop = true
billboard.Adornee = topBlock
billboard.Parent = topBlock

local barBackground = Instance.new("Frame")
barBackground.Size = UDim2.new(1, 0, 1, 0)
barBackground.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
barBackground.BorderSizePixel = 0
barBackground.Parent = billboard

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(1, 0, 1, 0)
barFill.BackgroundColor3 = Color3.new(0.9, 0.2, 0.2)
barFill.BorderSizePixel = 0
barFill.Parent = barBackground

local function updateHealthBar()
	local fraction = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
	barFill.Size = UDim2.new(fraction, 0, 1, 0)
end

humanoid.HealthChanged:Connect(updateHealthBar)
updateHealthBar()
