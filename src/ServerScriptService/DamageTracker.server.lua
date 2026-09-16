local Players = game:GetService("Players")

local DUMMY_RESPAWN_DELAY = 3

local function onHumanoidDied(humanoid, characterModel)
	local attackerId = humanoid:GetAttribute("LastAttacker")
	local victimPlayer = Players:GetPlayerFromCharacter(characterModel)

	if victimPlayer then
		local deaths = victimPlayer:FindFirstChild("leaderstats") and victimPlayer.leaderstats:FindFirstChild("Deaths")
		if deaths then
			deaths.Value += 1
		end
	end

	if attackerId then
		local attacker = Players:GetPlayerByUserId(attackerId)
		if attacker and attacker ~= victimPlayer then
			local kills = attacker:FindFirstChild("leaderstats") and attacker.leaderstats:FindFirstChild("Kills")
			if kills then
				kills.Value += 1
			end
		end
	end

	if characterModel.Name == "TestDummy" then
		task.wait(DUMMY_RESPAWN_DELAY)
		humanoid.Health = humanoid.MaxHealth
	end
end

local function connectCharacter(characterModel)
	local humanoid = characterModel:WaitForChild("Humanoid")
	humanoid.Died:Connect(function()
		onHumanoidDied(humanoid, characterModel)
	end)
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(connectCharacter)
end)

local dummy = workspace:WaitForChild("TestDummy")
connectCharacter(dummy)
