local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HUD"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local healthBarBackground = Instance.new("Frame")
healthBarBackground.Size = UDim2.new(0, 200, 0, 20)
healthBarBackground.Position = UDim2.new(0, 20, 1, -40)
healthBarBackground.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
healthBarBackground.BorderSizePixel = 0
healthBarBackground.Parent = screenGui

local healthBarFill = Instance.new("Frame")
healthBarFill.Size = UDim2.new(1, 0, 1, 0)
healthBarFill.BackgroundColor3 = Color3.new(0.2, 0.9, 0.3)
healthBarFill.BorderSizePixel = 0
healthBarFill.Parent = healthBarBackground

local healthLabel = Instance.new("TextLabel")
healthLabel.Size = UDim2.new(1, 0, 1, 0)
healthLabel.BackgroundTransparency = 1
healthLabel.TextColor3 = Color3.new(1, 1, 1)
healthLabel.Font = Enum.Font.GothamBold
healthLabel.TextSize = 14
healthLabel.Text = "100 / 100"
healthLabel.Parent = healthBarBackground

local function bindHumanoid(character)
	local humanoid = character:WaitForChild("Humanoid")

	local function updateHealth()
		local fraction = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
		healthBarFill.Size = UDim2.new(fraction, 0, 1, 0)
		healthLabel.Text = string.format("%d / %d", math.ceil(humanoid.Health), humanoid.MaxHealth)
	end

	humanoid.HealthChanged:Connect(updateHealth)
	updateHealth()
end

if player.Character then
	bindHumanoid(player.Character)
end
player.CharacterAdded:Connect(bindHumanoid)
