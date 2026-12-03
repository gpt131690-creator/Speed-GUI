-- Speed GUI - Elegant Minimal Edition
-- Run in Executor

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ElegantSpeedGui")
if old then old:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ElegantSpeedGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- ===== الأيقونة =====
local icon = Instance.new("TextButton")
icon.Size = UDim2.new(0, 52, 0, 52)
icon.Position = UDim2.new(0, 30, 0.35, 0)
icon.BackgroundColor3 = Color3.fromRGB(24, 22, 40)
icon.Text = "⚡"
icon.TextColor3 = Color3.fromRGB(180, 160, 255)
icon.TextSize = 26
icon.Font = Enum.Font.GothamBold
icon.Parent = screenGui

local iconCorner = Instance.new("UICorner")
iconCorner.CornerRadius = UDim.new(1, 0)
iconCorner.Parent = icon

local iconStroke = Instance.new("UIStroke")
iconStroke.Color = Color3.fromRGB(160, 140, 255)
iconStroke.Thickness = 1.5
iconStroke.Transparency = 0.35
iconStroke.Parent = icon

-- توهج ناعم
local glow = Instance.new("ImageLabel")
glow.Size = UDim2.new(1, 40, 1, 40)
glow.Position = UDim2.new(0, -20, 0, -20)
glow.BackgroundTransparency = 1
glow.Image = "rbxassetid://5028857084"
glow.ImageColor3 = Color3.fromRGB(160, 140, 255)
glow.ImageTransparency = 0.75
glow.Parent = icon

-- نبض خفيف
task.spawn(function()
    while icon.Parent do
        local tween = TweenService:Create(glow, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            ImageTransparency = 0.9
        })
        tween:Play()
        tween.Completed:Wait()
        local tween2 = TweenService:Create(glow, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            ImageTransparency = 0.75
        })
        tween2:Play()
        tween2.Completed:Wait()
    end
end)

-- سحب الأيقونة
local dragging = false
local dragStart, startPos

icon.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = icon.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        icon.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ===== القائمة =====
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 190, 0, 150)
panel.Position = UDim2.new(0, 30, 0.35, 64)
panel.BackgroundColor3 = Color3.fromRGB(22, 20, 36)
panel.BackgroundTransparency = 0.08
panel.BorderSizePixel = 0
panel.Visible = false
panel.Active = true
panel.Draggable = true
panel.Parent = screenGui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 14)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(160, 140, 255)
panelStroke.Thickness = 1.5
panelStroke.Transparency = 0.4
panelStroke.Parent = panel

-- تدرج ناعم
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 140, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 180, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 140, 255))
}
gradient.Rotation = 45
gradient.Transparency = NumberSequence.new{
    NumberSequenceKeypoint.new(0, 0.92),
    NumberSequenceKeypoint.new(1, 0.96)
}
gradient.Parent = panel

-- عنوان
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 28)
title.BackgroundTransparency = 1
title.Text = "⚡  SPEED"
title.TextColor3 = Color3.fromRGB(200, 190, 255)
title.TextSize = 15
title.Font = Enum.Font.GothamBold
title.Parent = panel

-- السرعة الحالية
local current = Instance.new("TextLabel")
current.Size = UDim2.new(1, -20, 0, 20)
current.Position = UDim2.new(0, 10, 0, 28)
current.BackgroundTransparency = 1
current.Text = "Current: 16"
current.TextColor3 = Color3.fromRGB(150, 150, 180)
current.TextSize = 11
current.Font = Enum.Font.Gotham
current.TextXAlignment = Enum.TextXAlignment.Left
current.Parent = panel

-- مربع الإدخال
local box = Instance.new("TextBox")
box.Size = UDim2.new(1, -20, 0, 42)
box.Position = UDim2.new(0, 10, 0, 52)
box.BackgroundColor3 = Color3.fromRGB(36, 34, 54)
box.BackgroundTransparency = 0.2
box.Text = ""
box.PlaceholderText = "1 - 1000"
box.TextColor3 = Color3.fromRGB(180, 220, 255)
box.PlaceholderColor3 = Color3.fromRGB(120, 120, 150)
box.TextSize = 18
box.Font = Enum.Font.GothamBold
box.ClearTextOnFocus = false
box.Parent = panel

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 9)
boxCorner.Parent = box

local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(160, 140, 255)
boxStroke.Thickness = 1.2
boxStroke.Transparency = 0.5
boxStroke.Parent = box

-- زر الحذف
local del = Instance.new("TextButton")
del.Size = UDim2.new(1, -20, 0, 30)
del.Position = UDim2.new(0, 10, 0, 104)
del.BackgroundColor3 = Color3.fromRGB(180, 50, 80)
del.BackgroundTransparency = 0.15
del.Text = "DELETE"
del.TextColor3 = Color3.fromRGB(255, 230, 240)
del.TextSize = 11
del.Font = Enum.Font.GothamBold
del.Parent = panel

local delCorner = Instance.new("UICorner")
delCorner.CornerRadius = UDim.new(0, 9)
delCorner.Parent = del

-- ===== منطق التغيير الفوري =====
box:GetPropertyChangedSignal("Text"):Connect(function()
    local num = tonumber(box.Text)
    if num and num >= 1 and num <= 1000 then
        local char = player.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = num
                current.Text = "Current: " .. num
                box.TextColor3 = Color3.fromRGB(180, 220, 255)
                boxStroke.Color = Color3.fromRGB(160, 140, 255)
            end
        end
    else
        box.TextColor3 = Color3.fromRGB(255, 120, 140)
        boxStroke.Color = Color3.fromRGB(255, 100, 120)
    end
end)

-- فتح/إغلاق
icon.MouseButton1Click:Connect(function()
    panel.Visible = not panel.Visible
end)

-- حذف
del.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- إعادة ضبط عند الموت
player.CharacterAdded:Connect(function()
    task.wait(1)
    local char = player.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = 16
            current.Text = "Current: 16"
            box.Text = ""
        end
    end
end)
