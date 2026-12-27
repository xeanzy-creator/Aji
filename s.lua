local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

local tekanS = false

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.S then
		tekanS = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.S then
		tekanS = false
	end
end)

while true do
	if tekanS then
		local arahMundur = -rootPart.CFrame.LookVector
		arahMundur = Vector3.new(arahMundur.X, 0, arahMundur.Z).Unit
		humanoid:Move(arahMundur, false)
	end
	task.wait()
end
