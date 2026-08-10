-- ================================================
-- j00bh00k WAVE COMPATIBLE - FINAL VERSION
-- Uses mouse movement instead of Camera.CFrame
-- ================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ====== CONFIG ======
local Config = {
    Aimbot = false,
    ESP = false,
    FOV = 90,
}

-- ====== CREATE GUI ======
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "j00bh00k_Wave"
screenGui.Parent = CoreGui
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 220)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 25)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Title
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
titleBar.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🎯 j00bh00k WAVE"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -33, 0, 3)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 14
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Aimbot Button
local aimBtn = Instance.new("TextButton")
aimBtn.Size = UDim2.new(0.8, 0, 0, 35)
aimBtn.Position = UDim2.new(0.1, 0, 0, 50)
aimBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 100)
aimBtn.Text = "🔴 AIMBOT OFF"
aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
aimBtn.TextSize = 14
aimBtn.Font = Enum.Font.GothamBold
aimBtn.Parent = mainFrame

aimBtn.MouseButton1Click:Connect(function()
    Config.Aimbot = not Config.Aimbot
    aimBtn.Text = Config.Aimbot and "🟢 AIMBOT ON" or "🔴 AIMBOT OFF"
    aimBtn.BackgroundColor3 = Config.Aimbot and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(60, 60, 100)
    print("🎯 Aimbot: " .. tostring(Config.Aimbot))
end)

-- ESP Button
local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(0.8, 0, 0, 35)
espBtn.Position = UDim2.new(0.1, 0, 0, 95)
espBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 100)
espBtn.Text = "🔴 ESP OFF"
espBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
espBtn.TextSize = 14
espBtn.Font = Enum.Font.GothamBold
espBtn.Parent = mainFrame

espBtn.MouseButton1Click:Connect(function()
    Config.ESP = not Config.ESP
    espBtn.Text = Config.ESP and "🟢 ESP ON" or "🔴 ESP OFF"
    espBtn.BackgroundColor3 = Config.ESP and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(60, 60, 100)
    print("👁️ ESP: " .. tostring(Config.ESP))
end)

-- FOV Slider
local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(0.5, -10, 0, 20)
fovLabel.Position = UDim2.new(0.05, 0, 0, 145)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "FOV: 90°"
fovLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
fovLabel.TextSize = 11
fovLabel.Font = Enum.Font.Gotham
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.Parent = mainFrame

local fovSlider = Instance.new("Frame")
fovSlider.Size = UDim2.new(0.5, 0, 0, 4)
fovSlider.Position = UDim2.new(0.3, 0, 0, 153)
fovSlider.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
fovSlider.Parent = mainFrame

local fovFill = Instance.new("Frame")
fovFill.Size = UDim2.new(0.5, 0, 1, 0)
fovFill.BackgroundColor3 = Color3.fromRGB(100, 80, 200)
fovFill.Parent = fovSlider

local fovValue = 90
local fovBtn = Instance.new("TextButton")
fovBtn.Size = UDim2.new(1, 0, 3, 0)
fovBtn.Position = UDim2.new(0, 0, -1, 0)
fovBtn.BackgroundTransparency = 1
fovBtn.Text = ""
fovBtn.Parent = fovSlider

fovBtn.MouseButton1Down:Connect(function()
    local conn
    conn = mouse.Move:Connect(function()
        local x = math.clamp((mouse.X - fovSlider.AbsolutePosition.X) / fovSlider.AbsoluteSize.X, 0, 1)
        fovFill.Size = UDim2.new(x, 0, 1, 0)
        fovValue = math.floor(30 + x * 150)
        fovLabel.Text = "FOV: " .. fovValue .. "°"
        Config.FOV = fovValue
    end)
    mouse.Button1Up:Connect(function() conn:Disconnect() end)
end)

-- Status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 18)
status.Position = UDim2.new(0, 0, 1, -18)
status.BackgroundTransparency = 1
status.Text = "💡 INSERT | Click buttons to enable"
status.TextColor3 = Color3.fromRGB(100, 150, 200)
status.TextSize = 9
status.Font = Enum.Font.Gotham
status.Parent = mainFrame

-- ====== ENEMY DETECTION ======
local function getEnemies()
    local enemies = {}
    local char = player.Character
    if not char or not char.PrimaryPart then return enemies end

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local c = p.Character
            if c and c.PrimaryPart then
                local h = c:FindFirstChild("Humanoid")
                if h and h.Health > 0 then
                    local myTeam = player:FindFirstChild("Team")
                    local theirTeam = p:FindFirstChild("Team")
                    local isTeammate = myTeam and theirTeam and myTeam.Name == theirTeam.Name

                    if not isTeammate then
                        local pos = c.PrimaryPart.Position
                        local screenPos = Camera:WorldToViewportPoint(pos)
                        table.insert(enemies, {
                            Player = p,
                            Position = pos,
                            Distance = (char.PrimaryPart.Position - pos).Magnitude,
                            ScreenX = screenPos.X,
                            ScreenY = screenPos.Y,
                            OnScreen = screenPos.Z > 0,
                        })
                    end
                end
            end
        end
    end

    table.sort(enemies, function(a, b) return a.Distance < b.Distance end)
    return enemies
end

-- ====== ESP ======
local espObjects = {}

local function updateESP()
    -- Clear old ESP
    for _, obj in ipairs(espObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    espObjects = {}

    if not Config.ESP then return end

    local enemies = getEnemies()
    for _, enemy in ipairs(enemies) do
        if enemy.OnScreen then
            -- Box
            local box = Instance.new("Frame")
            box.Size = UDim2.new(0, 40, 0, 60)
            box.Position = UDim2.new(0, enemy.ScreenX - 20, 0, enemy.ScreenY - 60)
            box.BackgroundTransparency = 0.8
            box.BorderSizePixel = 2
            box.BorderColor3 = Color3.fromRGB(0, 255, 0)
            box.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            box.Parent = screenGui
            table.insert(espObjects, box)

            -- Name
            local name = Instance.new("TextLabel")
            name.Size = UDim2.new(0, 80, 0, 16)
            name.Position = UDim2.new(0, enemy.ScreenX - 40, 0, enemy.ScreenY - 75)
            name.BackgroundTransparency = 1
            name.Text = enemy.Player.Name
            name.TextColor3 = Color3.fromRGB(255, 255, 255)
            name.TextSize = 10
            name.Font = Enum.Font.GothamBold
            name.Parent = screenGui
            table.insert(espObjects, name)
        end
    end
end

-- ====== AIMBOT (MOUSE MOVEMENT) ======
local function runAimbot()
    if not Config.Aimbot then return end

    local enemies = getEnemies()
    if #enemies == 0 then return end

    local target = enemies[1]
    
    if target.OnScreen then
        -- Calculate FOV
        local viewport = Camera.ViewportSize
        local centerX = viewport.X / 2
        local centerY = viewport.Y / 2
        local offsetX = target.ScreenX - centerX
        local offsetY = target.ScreenY - centerY
        local fovAngle = math.sqrt(offsetX^2 + offsetY^2) / math.min(viewport.X, viewport.Y) * 180

        if fovAngle <= Config.FOV then
            -- Move mouse to enemy position (Wave compatible)
            mousemoveabs(target.ScreenX, target.ScreenY)
            print("🎯 Aiming at: " .. target.Player.Name .. " (" .. math.floor(target.Distance) .. "m)")
        end
    end
end

-- ====== MAIN LOOP ======
RunService.Stepped:Connect(function()
    runAimbot()
    updateESP()
end)

-- ====== INSERT KEY ======
local visible = true
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        visible = not visible
        screenGui.Enabled = visible
        mainFrame.Visible = visible
    end
end)

-- ====== DRAG ======
local dragging, dragStart, startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("========================================")
print("🎯 j00bh00k WAVE LOADED!")
print("========================================")
print("💡 Click AIMBOT to enable (uses mouse movement)")
print("💡 Click ESP to enable")
print("💡 Press INSERT to toggle GUI")
print("========================================")
