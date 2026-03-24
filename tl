local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "CoolMenu"
gui.Parent = playerGui

-- Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 160)
frame.Position = UDim2.new(0.5, -125, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

-- Title Bar
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
title.Text = "🔥 Cool Menu"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = frame

Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

-- Container
local container = Instance.new("Frame")
container.Size = UDim2.new(1, 0, 1, -35)
container.Position = UDim2.new(0, 0, 0, 35)
container.BackgroundTransparency = 1
container.Parent = frame

-- Layout
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center
layout.Parent = container

-- Remote refs
local rs = game:GetService("ReplicatedStorage")
local remotes = rs:WaitForChild("Remotes")

local speedRemote = remotes:WaitForChild("PlayerDataChanged")
local foodRemote = remotes:WaitForChild("UseTool")

-- States
local speedOn = false
local foodOn = false

-- Create Toggle Button function
local function createButton(text)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0, 40)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.Text = text .. ": OFF"
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.Parent = container

    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    return btn
end

-- Buttons
local speedBtn = createButton("Speed")
local foodBtn = createButton("Food")

-- Speed Loop
local function speedLoop()
    while speedOn do
        speedRemote:FireServer("SpeedReveal", 0.9983104091133785)
        task.wait(0.1)
        speedRemote:FireServer("SpeedReveal", 1)
        task.wait(0.1)
    end
end

-- Food Loop
local function foodLoop()
    while foodOn do
        foodRemote:FireServer("Food")
        task.wait(0.1)
    end
end

-- Button logic
speedBtn.MouseButton1Click:Connect(function()
    speedOn = not speedOn

    if speedOn then
        speedBtn.Text = "Speed: ON"
        speedBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 100)
        task.spawn(speedLoop)
    else
        speedBtn.Text = "Speed: OFF"
        speedBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end
end)

foodBtn.MouseButton1Click:Connect(function()
    foodOn = not foodOn

    if foodOn then
        foodBtn.Text = "Food: ON"
        foodBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 100)
        task.spawn(foodLoop)
    else
        foodBtn.Text = "Food: OFF"
        foodBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end
end)

-- Dragging
local dragging = false
local dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

title.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)
