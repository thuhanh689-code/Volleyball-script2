-- Volleyball Custom Panel
-- For your own Roblox experience in Roblox Studio.
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VolleyballCustomPanel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 270)
frame.Position = UDim2.new(0.5, -140, 0.5, -135)
frame.BackgroundColor3 = Color3.fromRGB(35, 25, 55)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "VOLLEYBALL CUSTOM"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function createButton(label, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(230, 40)
    button.Position = UDim2.fromOffset(25, y)
    button.BackgroundColor3 = Color3.fromRGB(100, 65, 180)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Text = label
    button.Parent = frame

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = button

    button.Activated:Connect(callback)
end

local function setSpeed(value)
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = value
    end
end

createButton("Speed 20", 65, function()
    setSpeed(20)
end)

createButton("Speed 30", 115, function()
    setSpeed(30)
end)

createButton("Reset Speed", 165, function()
    setSpeed(16)
end)

createButton("Close Panel", 215, function()
    gui:Destroy()
end)
