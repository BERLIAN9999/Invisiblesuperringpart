local Folder = Instance.new("Folder", Workspace)
local Part = Instance.new("Part", Folder)
local Attachment1 = Instance.new("Attachment", Part)
Part.Anchored = true
Part.CanCollide = false
Part.Transparency = 1

if not getgenv().Network then
	getgenv().Network = { }
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local humanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
if not humanoidRootPart then
	LocalPlayer.CharacterAdded:Wait()
	humanoidRootPart = LocalPlayer.Character:WaitForChild("HumanoidRootPart")
end

local Button
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.Name = "BringPartGUI"

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 300, 0, 240)
Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Frame.Active = true
Frame.Draggable = true

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "KING BERLIAN 👑"
Title.TextColor3 = Color3.fromRGB(0, 0, 255)
Title.TextStrokeTransparency = 0
Title.TextScaled = true
Title.Font = Enum.Font.SourceSansBold

Button = Instance.new("TextButton", Frame)
Button.Size = UDim2.new(0, 180, 0, 40)
Button.Position = UDim2.new(0.5, -90, 0.25, 0)
Button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Font = Enum.Font.SourceSansBold
Button.TextSize = 18
Button.Text = "Bring Parts | Off"

local StrengthLabel = Instance.new("TextLabel", Frame)
StrengthLabel.Size = UDim2.new(0, 120, 0, 30)
StrengthLabel.Position = UDim2.new(0.1, 0, 0.55, 0)
StrengthLabel.BackgroundTransparency = 1
StrengthLabel.Text = "Strength:"
StrengthLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
StrengthLabel.Font = Enum.Font.SourceSansBold
StrengthLabel.TextScaled = true

local StrengthBox = Instance.new("TextBox", Frame)
StrengthBox.Size = UDim2.new(0, 100, 0, 30)
StrengthBox.Position = UDim2.new(0.6, 0, 0.55, 0)
StrengthBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
StrengthBox.TextColor3 = Color3.fromRGB(0, 255, 0)
StrengthBox.Text = "100000"
StrengthBox.ClearTextOnFocus = false
StrengthBox.Font = Enum.Font.SourceSansBold
StrengthBox.TextScaled = true

local RadiusLabel = Instance.new("TextLabel", Frame)
RadiusLabel.Size = UDim2.new(0, 120, 0, 30)
RadiusLabel.Position = UDim2.new(0.1, 0, 0.72, 0)
RadiusLabel.BackgroundTransparency = 1
RadiusLabel.Text = "Radius:"
RadiusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
RadiusLabel.Font = Enum.Font.SourceSansBold
RadiusLabel.TextScaled = true

local RadiusBox = Instance.new("TextBox", Frame)
RadiusBox.Size = UDim2.new(0, 100, 0, 30)
RadiusBox.Position = UDim2.new(0.6, 0, 0.72, 0)
RadiusBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
RadiusBox.TextColor3 = Color3.fromRGB(0, 255, 255)
RadiusBox.Text = "50"
RadiusBox.ClearTextOnFocus = false
RadiusBox.Font = Enum.Font.SourceSansBold
RadiusBox.TextScaled = true

local function updateValues()
	local strength = tonumber(StrengthBox.Text) or 100000
	local radius = tonumber(RadiusBox.Text) or 50
	for _, v in pairs(Workspace:GetDescendants()) do
		if v:IsA("Torque") then
			v.Torque = Vector3.new(strength, strength, strength)
		elseif v:IsA("AlignPosition") then
			v.MaxForce = math.huge
			v.MaxVelocity = math.huge
			v.Responsiveness = radius
		end
	end
end

StrengthBox.FocusLost:Connect(updateValues)
RadiusBox.FocusLost:Connect(updateValues)

local blackHoleActive = false
function toggleBlackHole()
	blackHoleActive = not blackHoleActive
	if blackHoleActive then
		Button.Text = "Bring Parts | On"
		spawn(function()
			while blackHoleActive do
				for _, v in pairs(Workspace:GetDescendants()) do
					if v:IsA("BasePart") and v.Anchored == false and v ~= humanoidRootPart then
						local ap = v:FindFirstChildOfClass("AlignPosition") or Instance.new("AlignPosition", v)
						ap.MaxForce = math.huge
						ap.MaxVelocity = math.huge
						ap.Responsiveness = tonumber(RadiusBox.Text) or 50
						local att = v:FindFirstChildOfClass("Attachment") or Instance.new("Attachment", v)
						ap.Attachment0 = att
						ap.Attachment1 = Attachment1
					end
				end
				wait(0.1)
			end
		end)
	else
		Button.Text = "Bring Parts | Off"
		for _, v in pairs(Workspace:GetDescendants()) do
			if v:IsA("AlignPosition") then
				v:Destroy()
			end
		end
	end
end

Button.MouseButton1Click:Connect(function() toggleBlackHole() end)
