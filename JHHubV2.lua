local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local infiniteJump = false
local humanoid

local function setup(character)
humanoid = character:WaitForChild("Humanoid")
local playerGui = player:WaitForChild("PlayerGui")

local gui = playerGui:FindFirstChild("JHHubV2")

if gui then
gui:Destroy()
end

gui = Instance.new("ScreenGui")
gui.Name = "JHHubV2"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,260,0,310)
frame.Position = UDim2.new(0.05,0,0.25,0)
frame.BackgroundColor3 = Color3.fromRGB(28,28,28)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0,170,255)
stroke.Thickness = 2
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(0,120,255)
title.BorderSizePixel = 0
title.Font = Enum.Font.GothamBold
title.Text = "JH Hub V2"
title.TextSize = 18
title.TextColor3 = Color3.new(1,1,1)
title.Parent = frame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0,12)
titleCorner.Parent = title

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1,-20,0,25)
speedLabel.Position = UDim2.new(0,10,0,50)
speedLabel.BackgroundTransparency = 1
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 14
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.Text = "Velocidad: "..humanoid.WalkSpeed
speedLabel.Parent = frame

local function createButton(text,y)
local button = Instance.new("TextButton")
button.Size = UDim2.new(0,220,0,35)
button.Position = UDim2.new(0,20,0,y)
button.BackgroundColor3 = Color3.fromRGB(45,45,45)
button.BorderSizePixel = 0
button.Font = Enum.Font.GothamBold
button.TextColor3 = Color3.new(1,1,1)
button.TextSize = 12
button.Text = text
button.TextWrapped = true
button.TextScaled = false
local bCorner = Instance.new("UICorner")
bCorner.CornerRadius = UDim.new(0,8)
bCorner.Parent = button

button.Parent = frame

button.MouseEnter:Connect(function()
TweenService:Create(button,TweenInfo.new(0.15),{
BackgroundColor3 = Color3.fromRGB(0,120,255)
}):Play()
end)

button.MouseLeave:Connect(function()
TweenService:Create(button,TweenInfo.new(0.15),{
BackgroundColor3 = Color3.fromRGB(45,45,45)
}):Play()
end)

return button

end

local speedUp = createButton("🚀 Subir Velocidad (+5)", 85)
local speedDown = createButton("🐢 Bajar Velocidad (-5)", 130)
local jumpOn = createButton("🦘 Salto Infinito ON", 175)
local jumpOff = createButton("❌ Salto Infinito OFF", 220)
local resetSpeed = createButton("🔄 Reset Speed", 265)
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0,30,0,30)
minimize.Position = UDim2.new(1,-38,0,5)
minimize.BackgroundColor3 = Color3.fromRGB(220,170,0)
minimize.BorderSizePixel = 0
minimize.Text = "-"
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 16
minimize.TextColor3 = Color3.new(1,1,1)
minimize.Parent = frame

local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(1,0)
miniCorner.Parent = minimize
local close = Instance.new("TextButton")
close.Size = UDim2.new(0,30,0,30)
close.Position = UDim2.new(0,8,0,5)
close.BackgroundColor3 = Color3.fromRGB(220,60,60)
close.BorderSizePixel = 0
close.Text = "X"
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.TextColor3 = Color3.new(1,1,1)
close.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1,0)
closeCorner.Parent = close

local open = Instance.new("TextButton")
open.Size = UDim2.new(0,60,0,60)
open.Position = UDim2.new(0.05,0,0.25,0)
open.BackgroundColor3 = Color3.fromRGB(0,120,255)
open.BorderSizePixel = 0
open.Text = "JH"
open.Font = Enum.Font.GothamBold
open.TextSize = 18
open.TextColor3 = Color3.new(1,1,1)
open.Visible = false
open.Parent = gui
open.Active = true
open.Draggable = true

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1,0)
openCorner.Parent = open

local function update()
speedLabel.Text = "Velocidad: "..humanoid.WalkSpeed
end

speedUp.MouseButton1Click:Connect(function()
humanoid.WalkSpeed = math.min(humanoid.WalkSpeed + 5, 500)
update()
end)

speedDown.MouseButton1Click:Connect(function()
humanoid.WalkSpeed = math.max(humanoid.WalkSpeed - 5, 0)
update()
end)

jumpOn.MouseButton1Click:Connect(function()
infiniteJump = true
end)

jumpOff.MouseButton1Click:Connect(function()
infiniteJump = false
end)
resetSpeed.MouseButton1Click:Connect(function()
humanoid.WalkSpeed = 16
update()
end)

close.MouseButton1Click:Connect(function()
gui:Destroy()
end)

minimize.MouseButton1Click:Connect(function()
open.Visible = true

local tween = TweenService:Create(
frame,
TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{Size = UDim2.new(0,260,0,0)}
)
tween:Play()
tween.Completed:Wait()

frame.Visible = false
frame.Size = UDim2.new(0,260,0,310)

end)
open.MouseButton1Click:Connect(function()
frame.Visible = true
open.Visible = false

frame.Size = UDim2.new(0,260,0,0)

TweenService:Create(
frame,
TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{Size = UDim2.new(0,260,0,310)}
):Play()

end)

UserInputService.JumpRequest:Connect(function()
if infiniteJump then
local char = player.Character
if char then
local hum = char:FindFirstChild("Humanoid")
if hum then
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end
end)

end

-- ===========================
-- JH Hub V2 - Parte 4/4
-- ===========================

if player.Character then
setup(player.Character)
end

player.CharacterAdded:Connect(function(character)
humanoid = character:WaitForChild("Humanoid")
end)
