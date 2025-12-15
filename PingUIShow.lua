pcall(function()

--================================================--
--  From FaaNeedMoney
--  Universal Ping UI (Android + Windows)
--================================================--

local Stats = game:GetService("Stats")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

-- anti duplicate
if CoreGui:FindFirstChild("FaaNeedMoneyPingUI") then
	CoreGui.FaaNeedMoneyPingUI:Destroy()
end

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FaaNeedMoneyPingUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0,220,0,55)
MainFrame.Position = UDim2.new(0.02,0,0.15,0)
MainFrame.BackgroundColor3 = Color3.fromRGB(15,15,15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner",MainFrame).CornerRadius = UDim.new(0,10)

-- Text (CENTER)
local PingText = Instance.new("TextLabel")
PingText.Size = UDim2.new(1,-50,1,0)
PingText.Position = UDim2.new(0,0,0,0)
PingText.BackgroundTransparency = 1
PingText.Font = Enum.Font.GothamBold
PingText.TextSize = 16
PingText.TextColor3 = Color3.new(1,1,1)
PingText.TextXAlignment = Enum.TextXAlignment.Center
PingText.TextYAlignment = Enum.TextYAlignment.Center
PingText.TextWrapped = true
PingText.Text = "Ping: -- ms\nFrom FaaNeedMoney"
PingText.Parent = MainFrame

-- Gradient RGB
local TextGradient = Instance.new("UIGradient")
TextGradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0,Color3.fromRGB(90,180,255)),
	ColorSequenceKeypoint.new(0.5,Color3.fromRGB(180,120,255)),
	ColorSequenceKeypoint.new(1,Color3.fromRGB(120,255,180))
}
TextGradient.Parent = PingText

-- Hide / Show Button
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0,32,0,32)
ToggleButton.Position = UDim2.new(1,-38,0,12)
ToggleButton.BackgroundColor3 = Color3.fromRGB(30,30,30)
ToggleButton.Text = "–"
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 18
ToggleButton.TextColor3 = Color3.fromRGB(255,255,255)
ToggleButton.BorderSizePixel = 0
ToggleButton.Parent = MainFrame
Instance.new("UICorner",ToggleButton).CornerRadius = UDim.new(0,8)

local VisibleState = true
ToggleButton.MouseButton1Click:Connect(function()
	VisibleState = not VisibleState
	PingText.Visible = VisibleState
	MainFrame.Size = VisibleState and UDim2.new(0,220,0,55) or UDim2.new(0,45,0,45)
	ToggleButton.Text = VisibleState and "–" or "+"
end)

-- Ping Update
task.spawn(function()
	while task.wait(1) do
		local Net = Stats:FindFirstChild("Network")
		if Net and Net.ServerStatsItem:FindFirstChild("Data Ping") then
			local Ping = math.floor(Net.ServerStatsItem["Data Ping"]:GetValue())
			PingText.Text = "Ping: "..Ping.." ms\nFrom FaaNeedMoney"
		end
	end
end)

-- Gradient Animation
local rot = 0
RunService.RenderStepped:Connect(function()
	rot = (rot + 1) % 360
	TextGradient.Rotation = rot
end)

-- Drag (Mobile + PC)
local dragging, dragStart, startPos
MainFrame.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1
	or i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = i.Position
		startPos = MainFrame.Position
	end
end)

UIS.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement
	or i.UserInputType == Enum.UserInputType.Touch) then
		local d = i.Position - dragStart
		MainFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + d.X,
			startPos.Y.Scale,
			startPos.Y.Offset + d.Y
		)
	end
end)

UIS.InputEnded:Connect(function()
	dragging = false
end)

end)
