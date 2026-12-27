local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("TombolS") then
	playerGui.TombolS:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "TombolS"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local tombolS = Instance.new("TextButton")
tombolS.Size = UDim2.new(0, 80, 0, 80)
tombolS.Position = UDim2.new(1, -110, 1, -180)
tombolS.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
tombolS.BackgroundTransparency = 0.3
tombolS.Text = "S"
tombolS.TextColor3 = Color3.fromRGB(255, 255, 255)
tombolS.TextSize = 36
tombolS.Font = Enum.Font.SourceSansBold
tombolS.Parent = gui
Instance.new("UICorner", tombolS).CornerRadius = UDim.new(0, 20)

local tombolKunci = Instance.new("TextButton")
tombolKunci.Size = UDim2.new(0, 80, 0, 35)
tombolKunci.Position = UDim2.new(1, -110, 1, -95)
tombolKunci.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
tombolKunci.Text = "🔓 Geser"
tombolKunci.TextColor3 = Color3.fromRGB(255, 255, 255)
tombolKunci.TextSize = 16
tombolKunci.Font = Enum.Font.SourceSansBold
tombolKunci.Parent = gui
Instance.new("UICorner", tombolKunci).CornerRadius = UDim.new(0, 10)

local terkunci = false
local ditekan = false
local dragging = false
local dragStart, startPos

tombolKunci.MouseButton1Click:Connect(function()
	terkunci = not terkunci
	tombolKunci.Text = terkunci and "🔒 Kunci" or "🔓 Geser"
	tombolKunci.BackgroundColor3 = terkunci and Color3.fromRGB(150, 0, 0) or Color3.fromRGB(0, 120, 0)
end)

tombolS.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		if terkunci then
			ditekan = true
			tombolS.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
		else
			dragging = true
			dragStart = input.Position
			startPos = tombolS.Position
		end
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
		local delta = input.Position - dragStart
		tombolS.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		tombolKunci.Position = UDim2.new(tombolS.Position.X.Scale, tombolS.Position.X.Offset, tombolS.Position.Y.Scale, tombolS.Position.Y.Offset + 85)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		ditekan = false
		dragging = false
		tombolS.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	end
end)

RunService.RenderStepped:Connect(function(dt)
	if not ditekan then return end
	local character = player.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if humanoid and rootPart then
		local arah = -rootPart.CFrame.LookVector
		arah = Vector3.new(arah.X, 0, arah.Z).Unit
		local kecepatan = humanoid.WalkSpeed
		rootPart.CFrame = rootPart.CFrame + (arah * kecepatan * dt)
	end
end)
