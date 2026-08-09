-- ================================================
-- j00bh00k - WAVE DYNAMIC INJECTION
-- Full script with actor-based loading
-- ================================================

-- ====== DETECT EXECUTOR ======
local executor = "Unknown"
pcall(function()
    local name = (identifyexecutor and identifyexecutor() or ""):lower()
    if name:find("wave") then executor = "Wave" end
    if name:find("synapse") then executor = "Synapse" end
    if _G.wave or _G.wave_inject then executor = "Wave" end
end)

print("🔍 j00bh00k running on: " .. executor)

-- ====== MAIN SCRIPT (Your Full Script Here) ======
-- This is your complete j00bh00k script
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ====== CONFIG ======
local Config = {
    Mode = "HvH",
    FOV = 90,
    Smoothness = 70,
    SilentAim = true,
    ThirdPerson = false,
    Aimbot = false,
    ESP = false,
    Triggerbot = false,
}

-- ====== CREATE GUI (CoreGui) ======
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "j00bh00k_Dynamic"
screenGui.Parent = CoreGui
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 460)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -230)
mainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 25)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
titleBar.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 1, 0)
titleLabel.Position = UDim2.new(0, 10, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "⚡ j00bh00k DYNAMIC"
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

-- ====== MODE BUTTONS ======
local modes = {"HvH", "Rage", "Legit"}
local modeBtns = {}

for i, mode in ipairs(modes) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.3, -5, 0, 30)
    btn.Position = UDim2.new((i-1) * 0.34, 0, 0, 45)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
    btn.Text = mode
    btn.TextColor3 = Color3.fromRGB(200, 200, 220)
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.Parent = mainFrame
    
    btn.MouseButton1Click:Connect(function()
        Config.Mode = mode
        for _, b in ipairs(modeBtns) do
            b.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
            b.TextColor3 = Color3.fromRGB(200, 200, 220)
        end
        btn.BackgroundColor3 = Color3.fromRGB(80, 50, 150)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        print("🔹 Mode: " .. mode)
    end)
    
    table.insert(modeBtns, btn)
end

-- ====== FEATURE TOGGLES ======
local features = {
    {name = "Aimbot", key = "aimbot", y = 90},
    {name = "ESP", key = "esp", y = 130},
    {name = "Trigger", key = "trigger", y = 170},
    {name = "Third Person", key = "third", y = 210},
}

local featStates = {}
local featBtns = {}

for i, feature in ipairs(features) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0, 28)
    btn.Position = UDim2.new(0.1, 0, 0, feature.y)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
    btn.Text = feature.name .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(200, 200, 220)
    btn.TextSize = 11
    btn.Font = Enum.Font.Gotham
    btn.Parent = mainFrame
    
    featStates[feature.key] = false
    
    btn.MouseButton1Click:Connect(function()
        featStates[feature.key] = not featStates[feature.key]
        local isOn = featStates[feature.key]
        btn.Text = feature.name .. ": " .. (isOn and "ON" or "OFF")
        btn.BackgroundColor3 = isOn and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(40, 40, 65)
        btn.TextColor3 = isOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 220)
        
        if feature.key == "esp" then Config.ESP = isOn end
        if feature.key == "trigger" then Config.Triggerbot = isOn end
        if feature.key == "third" then Config.ThirdPerson = isOn end
        if feature.key == "aimbot" then Config.Aimbot = isOn end
        print("🔹 " .. feature.name .. ": " .. tostring(isOn))
    end)
    
    table.insert(featBtns, btn)
end

-- ====== SLIDERS ======
local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(0.5, -10, 0, 20)
fovLabel.Position = UDim2.new(0.05, 0, 0, 255)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "FOV: 90°"
fovLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
fovLabel.TextSize = 11
fovLabel.Font = Enum.Font.Gotham
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.Parent = mainFrame

local fovSlider = Instance.new("Frame")
fovSlider.Size = UDim2.new(0.5, 0, 0, 4)
fovSlider.Position = UDim2.new(0.3, 0, 0, 263)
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

local smoothLabel = Instance.new("TextLabel")
smoothLabel.Size = UDim2.new(0.5, -10, 0, 20)
smoothLabel.Position = UDim2.new(0.05, 0, 0, 290)
smoothLabel.BackgroundTransparency = 1
smoothLabel.Text = "Smooth: 70%"
smoothLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
smoothLabel.TextSize = 11
smoothLabel.Font = Enum.Font.Gotham
smoothLabel.TextXAlignment = Enum.TextXAlignment.Left
smoothLabel.Parent = mainFrame

local smoothSlider = Instance.new("Frame")
smoothSlider.Size = UDim2.new(0.5, 0, 0, 4)
smoothSlider.Position = UDim2.new(0.3, 0, 0, 298)
smoothSlider.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
smoothSlider.Parent = mainFrame

local smoothFill = Instance.new("Frame")
smoothFill.Size = UDim2.new(0.7, 0, 1, 0)
smoothFill.BackgroundColor3 = Color3.fromRGB(100, 80, 200)
smoothFill.Parent = smoothSlider

local smoothValue = 70
local smoothBtn = Instance.new("TextButton")
smoothBtn.Size = UDim2.new(1, 0, 3, 0)
smoothBtn.Position = UDim2.new(0, 0, -1, 0)
smoothBtn.BackgroundTransparency = 1
smoothBtn.Text = ""
smoothBtn.Parent = smoothSlider

smoothBtn.MouseButton1Down:Connect(function()
    local conn
    conn = mouse.Move:Connect(function()
        local x = math.clamp((mouse.X - smoothSlider.AbsolutePosition.X) / smoothSlider.AbsoluteSize.X, 0, 1)
        smoothFill.Size = UDim2.new(x, 0, 1, 0)
        smoothValue = math.floor(10 + x * 90)
        smoothLabel.Text = "Smooth: " .. smoothValue .. "%"
        Config.Smoothness = smoothValue
    end)
    mouse.Button1Up:Connect(function() conn:Disconnect() end)
end)

local silentBtn = Instance.new("TextButton")
silentBtn.Size = UDim2.new(0.8, 0, 0, 28)
silentBtn.Position = UDim2.new(0.1, 0, 0, 335)
silentBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 65)
silentBtn.Text = "🔇 Silent Aim: ON"
silentBtn.TextColor3 = Color3.fromRGB(200, 200, 220)
silentBtn.TextSize = 11
silentBtn.Font = Enum.Font.Gotham
silentBtn.Parent = mainFrame

local silentOn = true
silentBtn.MouseButton1Click:Connect(function()
    silentOn = not silentOn
    Config.SilentAim = silentOn
    silentBtn.Text = "🔇 Silent Aim: " .. (silentOn and "ON" or "OFF")
    silentBtn.BackgroundColor3 = silentOn and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(40, 40, 65)
    silentBtn.TextColor3 = silentOn and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 220)
end)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 18)
status.Position = UDim2.new(0, 0, 1, -18)
status.BackgroundTransparency = 1
status.Text = "💡 INSERT | Mode: HvH"
status.TextColor3 = Color3.fromRGB(100, 150, 200)
status.TextSize = 9
status.Font = Enum.Font.Gotham
status.Parent = mainFrame

-- ====== FOV CIRCLE ======
local fovCircle = Instance.new("Frame")
fovCircle.Size = UDim2.new(0, 200, 0, 200)
fovCircle.Position = UDim2.new(0.5, -100, 0.5, -100)
fovCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fovCircle.BackgroundTransparency = 0.9
fovCircle.BorderSizePixel = 2
fovCircle.BorderColor3 = Color3.fromRGB(150, 50, 255)
fovCircle.Visible = true
fovCircle.Parent = screenGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = fovCircle

local fovText = Instance.new("TextLabel")
fovText.Size = UDim2.new(1, 0, 0.2, 0)
fovText.Position = UDim2.new(0, 0, 0.4, 0)
fovText.BackgroundTransparency = 1
fovText.Text = "FOV: 90°"
fovText.TextColor3 = Color3.fromRGB(150, 50, 255)
fovText.TextSize = 11
fovText.Font = Enum.Font.Gotham
fovText.Parent = fovCircle

-- ====== CORE FUNCTIONS ======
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
                        table.insert(enemies, {
                            Player = p,
                            Character = c,
                            Position = c.PrimaryPart.Position,
                            Distance = (char.PrimaryPart.Position - c.PrimaryPart.Position).Magnitude,
                            Health = h.Health,
                            MaxHealth = h.MaxHealth,
                            Humanoid = h,
                            ScreenPos = Camera:WorldToViewportPoint(c.PrimaryPart.Position),
                        })
                    end
                end
            end
        end
    end
    
    table.sort(enemies, function(a, b) return a.Distance < b.Distance end)
    return enemies
end

local function isVisible(targetPos, targetChar)
    local char = player.Character
    if not char or not char.PrimaryPart then return false
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    params.FilterDescendantsInstances = {char, targetChar}
    
    local result = workspace:Raycast(
        Camera.CFrame.Position,
        (targetPos - Camera.CFrame.Position).Unit * 1000,
        params
    )
    
    if result and result.Instance:IsDescendantOf(targetChar) then
        return true
    end
    return false
end

local espObjects = {}

local function updateESP()
    for _, obj in ipairs(espObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    espObjects = {}
    
    if not Config.ESP then return end
    
    local enemies = getEnemies()
    for _, enemy in ipairs(enemies) do
        local pos = enemy.ScreenPos
        local onScreen = pos.Z > 0
        
        if onScreen then
            local visible = isVisible(enemy.Position, enemy.Character)
            local color = visible and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            
            local box = Instance.new("Frame")
            box.Size = UDim2.new(0, 40, 0, 60)
            box.Position = UDim2.new(0, pos.X - 20, 0, pos.Y - 60)
            box.BackgroundTransparency = 0.8
            box.BorderSizePixel = 2
            box.BorderColor3 = color
            box.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            box.Parent = screenGui
            table.insert(espObjects, box)
            
            local name = Instance.new("TextLabel")
            name.Size = UDim2.new(0, 80, 0, 16)
            name.Position = UDim2.new(0, pos.X - 40, 0, pos.Y - 75)
            name.BackgroundTransparency = 1
            name.Text = enemy.Player.Name
            name.TextColor3 = Color3.fromRGB(255, 255, 255)
            name.TextSize = 10
            name.Font = Enum.Font.GothamBold
            name.Parent = screenGui
            table.insert(espObjects, name)
            
            local healthPercent = enemy.Health / enemy.MaxHealth
            local healthColor = healthPercent > 0.5 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
            
            local bar = Instance.new("Frame")
            bar.Size = UDim2.new(0, 4, 0, 50)
            bar.Position = UDim2.new(0, pos.X + 22, 0, pos.Y - 60)
            bar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            bar.BorderSizePixel = 0
            bar.Parent = screenGui
            table.insert(espObjects, bar)
            
            local fill = Instance.new("Frame")
            fill.Size = UDim2.new(1, 0, healthPercent, 0)
            fill.Position = UDim2.new(0, 0, 1 - healthPercent, 0)
            fill.BackgroundColor3 = healthColor
            fill.BorderSizePixel = 0
            fill.Parent = bar
            table.insert(espObjects, fill)
        end
    end
end

local function runAimbot()
    if not Config.Aimbot then return end
    
    local enemies = getEnemies()
    if #enemies == 0 then return end
    
    local target = enemies[1]
    local pos = target.ScreenPos
    
    if pos.Z > 0 then
        local viewport = Camera.ViewportSize
        local center = Vector2.new(viewport.X / 2, viewport.Y / 2)
        local offset = Vector2.new(pos.X - center.X, pos.Y - center.Y)
        local fovAngle = offset.Magnitude / math.min(viewport.X, viewport.Y) * 180
        
        if fovAngle <= Config.FOV then
            local lookAt = CFrame.lookAt(Camera.CFrame.Position, target.Position)
            local smoothFactor = Config.Smoothness / 100
            
            if Config.SilentAim then
                Camera.CFrame = Camera.CFrame:Lerp(lookAt, smoothFactor)
            else
                Camera.CFrame = Camera.CFrame:Lerp(lookAt, smoothFactor * 0.5)
            end
        end
    end
end

local triggerCooldown = 0

local function runTriggerbot()
    if not Config.Triggerbot then return end
    if tick() - triggerCooldown < 0.1 then return end
    
    local mousePos = mouse.Hit.Position
    local enemies = getEnemies()
    
    for _, enemy in ipairs(enemies) do
        if (enemy.Position - mousePos).Magnitude < 3 then
            mouse1click()
            triggerCooldown = tick()
            break
        end
    end
end

local function updateThirdPerson()
    if not Config.ThirdPerson then
        Camera.CameraType = Enum.CameraType.Custom
        return
    end
    
    local char = player.Character
    if not char or not char.PrimaryPart then return
    
    local offset = 10
    local camPos = char.PrimaryPart.Position - (Camera.CFrame.LookVector * offset) + Vector3.new(0, 3, 0)
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.CFrame = CFrame.lookAt(camPos, char.PrimaryPart.Position + Vector3.new(0, 1, 0))
end

-- ====== MAIN LOOP ======
RunService.Stepped:Connect(function()
    runAimbot()
    updateESP()
    runTriggerbot()
    updateThirdPerson()
    
    local size = (Config.FOV / 180) * 400
    fovCircle.Size = UDim2.new(0, size, 0, size)
    fovCircle.Position = UDim2.new(0.5, -size/2, 0.5, -size/2)
    fovText.Text = "FOV: " .. Config.FOV .. "°"
end)

-- ====== INSERT KEY ======
local visible = true
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        visible = not visible
        screenGui.Enabled = visible
        mainFrame.Visible = visible
        fovCircle.Visible = visible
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
print("⚡ j00bh00k DYNAMIC LOADED!")
print("========================================")
print("🎯 Features:")
print("  • 3 Modes: HvH, Rage, Legit")
print("  • Silent Aim")
print("  • ESP (Boxes, Names, Health)")
print("  • Triggerbot")
print("  • Third Person")
print("  • FOV Circle")
print("----------------------------------------")
print("🎮 Controls:")
print("  INSERT - Toggle GUI")
print("  Click modes and features to enable")
print("========================================")
print("✅ Executor: " .. executor)
print("========================================")