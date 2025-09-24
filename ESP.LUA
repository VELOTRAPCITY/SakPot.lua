local Players = game:GetService("Players")

local function addNameTag(player)
	if player.Character then
		local head = player.Character:FindFirstChild("Head")
		if head and not head:FindFirstChild("NameTag") then
			-- Create BillboardGui
			local billboard = Instance.new("BillboardGui")
			billboard.Name = "NameTag"
			billboard.Adornee = head
			billboard.Parent = head
			billboard.Size = UDim2.new(0, 200, 0, 50)
			billboard.StudsOffset = Vector3.new(0, 2, 0)
			billboard.AlwaysOnTop = true

			-- Create TextLabel
			local textLabel = Instance.new("TextLabel")
			textLabel.Parent = billboard
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Text = player.Name -- or player.DisplayName
			textLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- white
			textLabel.TextStrokeTransparency = 0.5
			textLabel.TextScaled = true
			textLabel.Font = Enum.Font.GothamBold
		end
	end
end

-- Add to existing players
for _, player in ipairs(Players:GetPlayers()) do
	player.CharacterAdded:Connect(function()
		addNameTag(player)
	end)
	if player.Character then
		addNameTag(player)
	end
end

-- Add to new players
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		addNameTag(player)
	end)
end)
