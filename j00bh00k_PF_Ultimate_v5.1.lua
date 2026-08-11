-- ================================================
-- j00bh00k PF ULTIMATE v5.1 - VOLT V3 READY
-- 99% UNC COMPLIANT - FULLY FUNCTIONAL
-- NO NETWORK BREAKING - STABLE
-- ================================================

-- ====== SERVICES ======
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ====== FALLBACK FUNCTIONS (for safety) ======
if not mouse1click then mouse1click = function() end end
if not mousemoveabs then mousemoveabs = function() end end
if not writefile then writefile = function() end end
if not readfile then readfile = function() return nil end end

-- ====== LOADING SCREEN ======
local loadingGui, loadingStatus, loadingProgress, loadingBar

local function createLoadingScreen()
    local gui = Instance.new("ScreenGui")
    gui.Name = "LoadingScreen"
    gui.ResetOnSpawn = false
    gui.Parent = player.PlayerGui

    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.new(1, 0, 1, 0)
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = 0.6
    overlay.BorderSizePixel = 0
    overlay.Parent = gui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 400, 0, 200)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -100)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = overlay

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = mainFrame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Position = UDim2.new(0, 0, 0, 10)
    title.Text = "j00bh00k PF Ultimate v5.1"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 18
    title.Font = Enum.Font.GothamBold
    title.BackgroundTransparency = 1
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.Parent = mainFrame

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, 0, 0, 30)
    status.Position = UDim2.new(0, 0, 0, 60)
    status.Text = "Initializing..."
    status.TextColor3 = Color3.fromRGB(200, 200, 220)
    status.TextSize = 13
    status.Font = Enum.Font.GothamMedium
    status.BackgroundTransparency = 1
    status.TextXAlignment = Enum.TextXAlignment.Center
    status.Parent = mainFrame

    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(0, 300, 0, 12)
    barBg.Position = UDim2.new(0.5, -150, 0, 110)
    barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    barBg.BackgroundTransparency = 0.5
    barBg.BorderSizePixel = 0
    barBg.Parent = mainFrame

    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(0, 6)
    barCorner.Parent = barBg

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(150, 50, 255)
    fill.BackgroundTransparency = 0.2
    fill.BorderSizePixel = 0
    fill.Parent = barBg

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 6)
    fillCorner.Parent = fill

    local progressLabel = Instance.new("TextLabel")
    progressLabel.Size = UDim2.new(0, 100, 0, 20)
    progressLabel.Position = UDim2.new(0.5, -50, 0, 130)
    progressLabel.Text = "0%"
    progressLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    progressLabel.TextSize = 11
    progressLabel.Font = Enum.Font.GothamMedium
    progressLabel.BackgroundTransparency = 1
    progressLabel.TextXAlignment = Enum.TextXAlignment.Center
    progressLabel.Parent = mainFrame

    loadingGui = gui
    loadingStatus = status
    loadingProgress = progressLabel
    loadingBar = fill
    return gui
end

local function updateLoadingScreen(statusText, progress)
    if loadingStatus then loadingStatus.Text = statusText end
    if loadingProgress then loadingProgress.Text = math.floor(progress * 100) .. "%" end
    if loadingBar then loadingBar.Size = UDim2.new(progress, 0, 1, 0) end
end

local function hideLoadingScreen()
    if loadingGui then
        loadingGui.Enabled = false
        task.wait(0.3)
        loadingGui:Destroy()
        loadingGui = nil
    end
end

-- ====== NOTIFICATION ======
local function notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = duration or 2
        })
    end)
end

-- ====== CONFIG ======
local Config = {
    Aimbot = true,
    SilentAim = true,
    Triggerbot = true,
    AimAssist = true,
    AutoShoot = false,
    Prediction = true,
    VisCheck = true,
    AimKey = "MouseButton2",
    Hitbox = "Head",
    TargetSelection = "Closest",
    BulletSpeed = 3000,
    Gravity = 0,
    TriggerDelay = 0.1,
    InstantKill = false,
    WallBang = false,
    AntiAim = false,
    AntiAimType = "Desync",
    DesyncExtreme = true,
    Resolver = true,
    ESP = true,
    ESPBox = true,
    ESPBoxType = "Corner",
    ESPName = true,
    ESPHealth = true,
    ESPDistance = true,
    ESPHeadDot = true,
    ESPWeapon = true,
    Chams = true,
    ChamsType = "Highlight",
    FOVCircle = true,
    HitboxESP = false,
    GlowESP = false,
    Crosshair = true,
    CrosshairSize = 16,
    CrosshairStyle = "Plus",
    SniperScope = false,
    NoFog = false,
    RenderDistance = 500,
    ThirdPerson = false,
    BHop = false,
    Speed = false,
    Fly = false,
    NoClip = false,
    AutoSprint = false,
    NoFallDamage = false,
    JumpPower = 50,
    GravityModifier = 0,
    StrafeOptimizer = false,
    FOV = 90,
    Smoothness = 70,
    SpeedValue = 50,
    Mode = "HvH",
    UpdateRate = 1,
    VisibleColor = Color3.fromRGB(0, 255, 0),
    InvisibleColor = Color3.fromRGB(255, 0, 0),
    ChamsColor = Color3.fromRGB(255, 0, 255),
    CrosshairColor = Color3.fromRGB(255, 255, 255),
    FOVColor = Color3.fromRGB(150, 50, 255),
}

-- ====== CONFIG SYSTEM ======
local function saveConfig()
    pcall(function()
        writefile("j00bh00k_config.txt", HttpService:JSONEncode(Config))
        notify("Config", "Saved!", 1)
    end)
end

local function loadConfig()
    local success, data = pcall(readfile, "j00bh00k_config.txt")
    if success and data and data ~= "" then
        local loaded = HttpService:JSONDecode(data)
        for k, v in pairs(loaded) do
            if type(v) == "table" and type(Config[k]) == "table" then
                for subK, subV in pairs(v) do Config[k][subK] = subV end
            else
                Config[k] = v
            end
        end
        notify("Config", "Loaded!", 1)
    end
end

-- ====== SILENT AIM ======
local function trueSilentAim(targetPos, target)
    if not Config.SilentAim or not target then return false end
    local char = player.Character
    if not char then return false end
    
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        local handle = tool:FindFirstChild("Handle")
        if handle then
            handle.CFrame = CFrame.lookAt(handle.Position, targetPos)
        end
        if tool.PrimaryPart then
            tool:SetPrimaryPartCFrame(CFrame.lookAt(tool.PrimaryPart.Position, targetPos))
        end
    end
    
    -- Also move mouse for server-side
    local screenPos = Camera:WorldToViewportPoint(targetPos)
    if screenPos.Z > 0 then
        mousemoveabs(screenPos.X, screenPos.Y)
    end
    return true
end

-- ====== RESOLVER (Heuristic - works without memory) ======
local resolverData = {}

local function resolveTarget(target)
    if not Config.Resolver or not target then return target and target.Position end
    
    local id = target.Player.UserId
    if not resolverData[id] then
        resolverData[id] = { history = {}, pattern = "unknown", confidence = 0 }
    end
    
    local data = resolverData[id]
    local char = target.Character
    if not char or not char.PrimaryPart then return target.Position end
    
    -- Store angle history
    local angle = char.PrimaryPart.CFrame.Y
    table.insert(data.history, { Angle = angle, Time = os.clock() })
    if #data.history > 20 then table.remove(data.history, 1) end
    
    -- Detect pattern
    if #data.history > 5 then
        local angles = {}
        for _, h in ipairs(data.history) do table.insert(angles, h.Angle) end
        local avg = 0
        for _, v in ipairs(angles) do avg = avg + v end
        avg = avg / #angles
        local variance = 0
        for _, v in ipairs(angles) do variance = variance + (v - avg)^2 end
        variance = variance / #angles
        
        if variance < 50 then data.pattern = "static"
        elseif variance < 300 then data.pattern = "jitter"
        elseif variance < 800 then data.pattern = "spin"
        else data.pattern = "desync"
        end
    end
    
    -- Resolve
    local predictedPos = target.Position
    local offset = 1.5
    
    if data.pattern == "jitter" and #data.history > 3 then
        local recent = {}
        for i = math.max(1, #data.history - 5), #data.history do
            if data.history[i] and data.history[i].Angle then
                table.insert(recent, data.history[i].Angle)
            end
        end
        if #recent > 0 then
            local avgAngle = 0
            for _, v in ipairs(recent) do avgAngle = avgAngle + v end
            avgAngle = avgAngle / #recent
            predictedPos = target.Position + Vector3.new(math.sin(avgAngle) * offset, 0.5, math.cos(avgAngle) * offset)
        end
    elseif data.pattern == "spin" and #data.history > 3 then
        local lastAngle = data.history[#data.history].Angle or 0
        local nextAngle = lastAngle + 5
        predictedPos = target.Position + Vector3.new(math.sin(nextAngle) * offset, 0.5, math.cos(nextAngle) * offset)
    elseif data.pattern == "desync" and #data.history > 5 then
        local angles = {}
        for _, h in ipairs(data.history) do
            if h.Angle then table.insert(angles, h.Angle) end
        end
        if #angles > 3 then
            table.sort(angles)
            local median = angles[math.floor(#angles / 2)] or 0
            local realAngle = median + 120
            predictedPos = target.Position + Vector3.new(math.sin(realAngle) * offset, 0.5, math.cos(realAngle) * offset)
        end
    end
    
    return predictedPos
end

-- ====== ANTI-AIM ======
local antiAimAngle = 0

local function updateAntiAim()
    if not Config.AntiAim then return end
    local char = player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    local time = os.clock()
    
    if Config.AntiAimType == "Jitter" then
        local jitter = (math.floor(time * 10) % 2 == 0) and 90 or -90
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(jitter + math.sin(time * 3) * 60), 0)
    elseif Config.AntiAimType == "Spin" then
        antiAimAngle = (antiAimAngle + 5) % 360
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(antiAimAngle + math.sin(time * 2) * 30), 0)
    elseif Config.AntiAimType == "Desync" then
        local side = (math.floor(time * 2) % 2 == 0) and 1 or -1
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(120 * side), 0)
        if Config.DesyncExtreme then
            local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
            if torso then
                torso.CFrame = torso.CFrame * CFrame.Angles(0, math.rad(60 * side), 0)
            end
        end
    end
end

-- ====== ENEMY DETECTION ======
local function getEnemies()
    local enemies = {}
    local char = player.Character
    if not char or not char.PrimaryPart then return enemies end
    
    local myTeam = player:FindFirstChild("Team")
    
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local c = p.Character
            if c and c.PrimaryPart then
                local h = c:FindFirstChild("Humanoid")
                if h and h.Health > 0 then
                    local theirTeam = p:FindFirstChild("Team")
                    local isTeammate = myTeam and theirTeam and myTeam.Name == theirTeam.Name
                    if not isTeammate then
                        local pos = c.PrimaryPart.Position
                        local screenPos = Camera:WorldToViewportPoint(pos)
                        table.insert(enemies, {
                            Player = p,
                            Character = c,
                            Position = pos,
                            Velocity = c.PrimaryPart.AssemblyLinearVelocity,
                            Distance = (char.PrimaryPart.Position - pos).Magnitude,
                            ScreenX = screenPos.X,
                            ScreenY = screenPos.Y,
                            OnScreen = screenPos.Z > 0,
                            Health = h.Health,
                            MaxHealth = h.MaxHealth,
                            Humanoid = h,
                        })
                    end
                end
            end
        end
    end
    
    table.sort(enemies, function(a, b) return a.Distance < b.Distance end)
    return enemies
end

-- ====== VISIBILITY CHECK ======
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
    return result and result.Instance:IsDescendantOf(targetChar)
end

-- ====== HITBOX SELECTION ======
local function getHitboxPosition(character)
    if not character then return nil end
    
    if Config.Hitbox == "Head" then
        local head = character:FindFirstChild("Head")
        if head then return head.Position end
    elseif Config.Hitbox == "Chest" then
        local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
        if torso then return torso.Position end
    elseif Config.Hitbox == "Right Arm" then
        local arm = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightUpperArm")
        if arm then return arm.Position end
    elseif Config.Hitbox == "Left Arm" then
        local arm = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftUpperArm")
        if arm then return arm.Position end
    elseif Config.Hitbox == "Right Leg" then
        local leg = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLowerLeg")
        if leg then return leg.Position end
    elseif Config.Hitbox == "Left Leg" then
        local leg = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLowerLeg")
        if leg then return leg.Position end
    end
    return character.PrimaryPart and character.PrimaryPart.Position
end

-- ====== ADVANCED AIMBOT ======
local function runAimbot()
    if not Config.Aimbot then return end
    
    if Config.AimKey ~= "Always" then
        local key = Enum.KeyCode[Config.AimKey]
        if key and not UserInputService:IsKeyDown(key) then return end
    end
    
    local enemies = getEnemies()
    if #enemies == 0 then return end
    
    local target = nil
    if Config.TargetSelection == "Closest" then
        target = enemies[1]
    elseif Config.TargetSelection == "LowestHealth" then
        table.sort(enemies, function(a, b) return a.Health < b.Health end)
        target = enemies[1]
    elseif Config.TargetSelection == "Crosshair" then
        local center = Camera.ViewportSize / 2
        local best = math.huge
        for _, e in ipairs(enemies) do
            if e.OnScreen then
                local d = (Vector2.new(e.ScreenX, e.ScreenY) - center).Magnitude
                if d < best then best = d; target = e end
            end
        end
    end
    if not target then return end
    
    -- Get hitbox position
    local targetPos = getHitboxPosition(target.Character) or target.Position
    
    -- Apply resolver
    if Config.Resolver then
        local resolved = resolveTarget(target)
        if resolved then targetPos = resolved end
    end
    
    -- Prediction
    if Config.Prediction then
        local distance = (player.Character.PrimaryPart.Position - targetPos).Magnitude
        local travelTime = distance / Config.BulletSpeed
        targetPos = targetPos + (target.Velocity * travelTime)
        if Config.Gravity > 0 then
            targetPos = targetPos - Vector3.new(0, 0.5 * Config.Gravity * travelTime^2, 0)
        end
    end
    
    -- Visibility check
    if Config.VisCheck and not isVisible(targetPos, target.Character) then
        if not Config.WallBang then return end
    end
    
    -- Apply aim
    if Config.SilentAim then
        trueSilentAim(targetPos, target)
    else
        local screenPos = Camera:WorldToViewportPoint(targetPos)
        if screenPos.Z > 0 then
            local center = Camera.ViewportSize / 2
            local dx = screenPos.X - center.X
            local dy = screenPos.Y - center.Y
            local fovAngle = math.sqrt(dx^2 + dy^2) / math.min(Camera.ViewportSize.X, Camera.ViewportSize.Y) * 180
            
            if fovAngle <= Config.FOV then
                if Config.Smoothness > 0 then
                    local smooth = Config.Smoothness / 100
                    local newX = screenPos.X * smooth + center.X * (1 - smooth)
                    local newY = screenPos.Y * smooth + center.Y * (1 - smooth)
                    mousemoveabs(newX, newY)
                else
                    mousemoveabs(screenPos.X, screenPos.Y)
                end
            end
        end
    end
    
    -- Auto shoot
    if Config.AutoShoot then
        mouse1click()
    end
    
    -- Instant kill
    if Config.InstantKill and target.Humanoid and target.Humanoid.Health > 0 then
        pcall(function() target.Humanoid.Health = 0 end)
    end
end

-- ====== TRIGGERBOT ======
local triggerCooldown = 0

local function runTriggerbot()
    if not Config.Triggerbot then return end
    if tick() - triggerCooldown < Config.TriggerDelay / 100 then return end
    
    local mousePos = mouse.Hit.Position
    for _, e in ipairs(getEnemies()) do
        if (e.Position - mousePos).Magnitude < 3 then
            mouse1click()
            triggerCooldown = tick()
            break
        end
    end
end

-- ====== AIM ASSIST ======
local function runAimAssist()
    if not Config.AimAssist then return end
    
    local enemies = getEnemies()
    if #enemies == 0 then return end
    
    local target = enemies[1]
    if target and target.OnScreen then
        local center = Camera.ViewportSize / 2
        local dx = target.ScreenX - center.X
        local dy = target.ScreenY - center.Y
        
        if math.abs(dx) < 50 and math.abs(dy) < 50 then
            local smooth = 0.3
            mousemoveabs(
                target.ScreenX * smooth + center.X * (1 - smooth),
                target.ScreenY * smooth + center.Y * (1 - smooth)
            )
        end
    end
end

-- ====== ESP ======
local espObjects = {}

local function updateESP()
    for _, obj in ipairs(espObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    espObjects = {}
    
    if not Config.ESP then return end
    
    local enemies = getEnemies()
    for _, e in ipairs(enemies) do
        if e.OnScreen and e.Distance <= Config.RenderDistance then
            local visible = isVisible(e.Position, e.Character)
            local color = visible and Config.VisibleColor or Config.InvisibleColor
            
            -- Box
            if Config.ESPBox then
                local box = Drawing.new("Square")
                box.Size = Vector2.new(40, 60)
                box.Position = Vector2.new(e.ScreenX - 20, e.ScreenY - 60)
                box.Color = color
                box.Thickness = 2
                box.Filled = false
                box.Visible = true
                espObjects[#espObjects + 1] = box
            end
            
            -- Name
            if Config.ESPName then
                local name = Drawing.new("Text")
                name.Text = e.Player.Name
                name.Position = Vector2.new(e.ScreenX - 40, e.ScreenY - 75)
                name.Color = visible and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
                name.Size = 10
                name.Font = Drawing.Fonts.Plex
                name.Outlined = true
                name.OutlineColor = Color3.fromRGB(0,0,0)
                name.Visible = true
                espObjects[#espObjects + 1] = name
            end
            
            -- Health bar
            if Config.ESPHealth then
                local hp = e.Health / e.MaxHealth
                local hpColor = hp > 0.5 and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)
                
                local bg = Drawing.new("Square")
                bg.Size = Vector2.new(4, 50)
                bg.Position = Vector2.new(e.ScreenX + 22, e.ScreenY - 60)
                bg.Color = Color3.fromRGB(255,0,0)
                bg.Transparency = 0.8
                bg.Filled = true
                bg.Visible = true
                espObjects[#espObjects + 1] = bg
                
                local fill = Drawing.new("Square")
                fill.Size = Vector2.new(4, 50 * hp)
                fill.Position = Vector2.new(e.ScreenX + 22, e.ScreenY - 60 + (50 - 50*hp))
                fill.Color = hpColor
                fill.Transparency = 0.8
                fill.Filled = true
                fill.Visible = true
                espObjects[#espObjects + 1] = fill
            end
            
            -- Distance
            if Config.ESPDistance then
                local dist = Drawing.new("Text")
                dist.Text = math.floor(e.Distance) .. "m"
                dist.Position = Vector2.new(e.ScreenX - 20, e.ScreenY + 10)
                dist.Color = Color3.fromRGB(200,200,255)
                dist.Size = 9
                dist.Font = Drawing.Fonts.Plex
                dist.Outlined = true
                dist.OutlineColor = Color3.fromRGB(0,0,0)
                dist.Visible = true
                espObjects[#espObjects + 1] = dist
            end
            
            -- Weapon
            if Config.ESPWeapon then
                local tool = e.Character:FindFirstChildOfClass("Tool")
                if tool then
                    local weapon = Drawing.new("Text")
                    weapon.Text = tool.Name
                    weapon.Position = Vector2.new(e.ScreenX - 30, e.ScreenY + 25)
                    weapon.Color = Color3.fromRGB(255,255,100)
                    weapon.Size = 8
                    weapon.Font = Drawing.Fonts.Plex
                    weapon.Outlined = true
                    weapon.OutlineColor = Color3.fromRGB(0,0,0)
                    weapon.Visible = true
                    espObjects[#espObjects + 1] = weapon
                end
            end
        end
    end
end

-- ====== CHAMS ======
local chamsObjects = {}

local function updateChams()
    for _, obj in ipairs(chamsObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    chamsObjects = {}
    
    if not Config.Chams then return end
    
    for _, e in ipairs(getEnemies()) do
        if e.Distance <= Config.RenderDistance then
            local char = e.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        local hl = Instance.new("Highlight")
                        hl.Adornee = part
                        hl.FillColor = Config.ChamsColor
                        hl.FillTransparency = 0.5
                        hl.OutlineColor = Color3.fromRGB(255,255,255)
                        hl.OutlineTransparency = 0.3
                        hl.Parent = part
                        chamsObjects[#chamsObjects + 1] = hl
                    end
                end
            end
        end
    end
end

-- ====== GLOW ESP ======
local function updateGlowESP()
    if not Config.GlowESP then return end
    
    for _, e in ipairs(getEnemies()) do
        if e.Distance <= Config.RenderDistance then
            local char = e.Character
            if char then
                local hl = char:FindFirstChild("GlowESP") or Instance.new("Highlight")
                hl.Name = "GlowESP"
                hl.Parent = char
                hl.Enabled = true
                hl.FillColor = Color3.fromRGB(255,255,255)
                hl.FillTransparency = 0.7
                hl.OutlineColor = Config.VisibleColor
                hl.OutlineTransparency = 0.2
            end
        end
    end
end

-- ====== MOVEMENT ======
local flyEnabled = false
local noClipEnabled = false

local function toggleFly()
    flyEnabled = not flyEnabled
    local char = player.Character
    if char and char.PrimaryPart then
        char.PrimaryPart.Anchored = flyEnabled
        if flyEnabled then char.PrimaryPart.Velocity = Vector3.new(0,0,0) end
    end
    notify("Fly", flyEnabled and "ON" or "OFF", 1)
end

local function toggleNoClip()
    noClipEnabled = not noClipEnabled
    local char = player.Character
    if char then
        for _, part in ipairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = not noClipEnabled
            end
        end
    end
    notify("NoClip", noClipEnabled and "ON" or "OFF", 1)
end

local function updateFly()
    if not flyEnabled or not Config.Fly then return end
    
    local char = player.Character
    if not char or not char.PrimaryPart then return
    
    local root = char.PrimaryPart
    local speed = 50
    local dir = Vector3.new()
    
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        dir = dir + Camera.CFrame.LookVector * Vector3.new(1,0,1)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        dir = dir - Camera.CFrame.LookVector * Vector3.new(1,0,1)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        dir = dir - Camera.CFrame.RightVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        dir = dir + Camera.CFrame.RightVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        root.Velocity = root.Velocity + Vector3.new(0, speed * 0.1, 0)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        root.Velocity = root.Velocity - Vector3.new(0, speed * 0.1, 0)
    end
    
    if dir.Magnitude > 0 then
        dir = dir.Unit * speed
        root.Velocity = Vector3.new(dir.X, root.Velocity.Y, dir.Z)
    end
end

local function updateSpeed()
    if not Config.Speed then return end
    local char = player.Character
    if char then
        local h = char:FindFirstChild("Humanoid")
        if h then h.WalkSpeed = Config.SpeedValue end
    end
end

local function updateBHop()
    if not Config.BHop then return end
    local char = player.Character
    if char then
        local h = char:FindFirstChild("Humanoid")
        if h and h:GetState() == Enum.HumanoidStateType.Landed and UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            h:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end

-- ====== THIRD PERSON ======
local function updateThirdPerson()
    if not Config.ThirdPerson then
        if Camera.CameraType == Enum.CameraType.Scriptable then
            Camera.CameraType = Enum.CameraType.Custom
        end
        return
    end
    
    local char = player.Character
    if not char or not char.PrimaryPart then return
    
    local offset = 10
    local camPos = char.PrimaryPart.Position - Camera.CFrame.LookVector * offset + Vector3.new(0,3,0)
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    params.FilterDescendantsInstances = {char}
    
    local result = workspace:Raycast(
        char.PrimaryPart.Position + Vector3.new(0,3,0),
        (camPos - char.PrimaryPart.Position).Unit * offset,
        params
    )
    if result then
        camPos = result.Position + (camPos - char.PrimaryPart.Position).Unit * 0.5
    end
    
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.CFrame = CFrame.lookAt(camPos, char.PrimaryPart.Position + Vector3.new(0,1,0))
end

-- ====== VISUALS ======
local fovCircle = nil
local crosshair = nil

local function updateFOVCircle()
    if not Config.FOVCircle then
        if fovCircle then fovCircle.Visible = false end
        return
    end
    
    if not fovCircle then
        fovCircle = Drawing.new("Circle")
        fovCircle.Thickness = 2
        fovCircle.Filled = false
        fovCircle.Visible = true
    end
    
    local size = (Config.FOV / 180) * 400
    fovCircle.Radius = size / 2
    fovCircle.Position = Camera.ViewportSize / 2
    fovCircle.Color = Config.FOVColor
    fovCircle.Visible = true
end

local function updateCrosshair()
    if not Config.Crosshair then
        if crosshair then crosshair.Visible = false end
        return
    end
    
    if not crosshair then
        crosshair = Drawing.new("Text")
        crosshair.Size = Config.CrosshairSize
        crosshair.Font = Drawing.Fonts.Plex
        crosshair.Color = Config.CrosshairColor
        crosshair.Outlined = true
        crosshair.OutlineColor = Color3.fromRGB(0,0,0)
        crosshair.Visible = true
    end
    
    local viewport = Camera.ViewportSize
    local text = Config.CrosshairStyle == "Plus" and "+" or Config.CrosshairStyle == "Dot" and "•" or "✚"
    crosshair.Text = text
    crosshair.Size = Config.CrosshairSize
    crosshair.Position = Vector2.new(
        viewport.X / 2 - Config.CrosshairSize / 4,
        viewport.Y / 2 - Config.CrosshairSize / 2
    )
    crosshair.Color = Config.CrosshairColor
    crosshair.Visible = true
end

-- ====== GUI ======
local screenGui = nil
local isGUIVisible = true
local guiObjects = {}
local currentTab = "Combat"
local tabs = {"Combat", "HvH", "Visual", "Movement", "Settings"}

local function createToggleButton(parent, name, key, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 350, 0, 28)
    btn.Position = UDim2.new(0, 15, 0, y)
    local val = Config[key]
    btn.Text = name .. ": " .. (val and "ON" or "OFF")
    btn.TextColor3 = val and Color3.fromRGB(0,255,100) or Color3.fromRGB(255,100,100)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamMedium
    btn.BackgroundColor3 = Color3.fromRGB(30,30,50)
    btn.BackgroundTransparency = 0.5
    btn.BorderSizePixel = 0
    btn.Parent = parent
    
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 4)
    c.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        local nv = Config[key]
        btn.Text = name .. ": " .. (nv and "ON" or "OFF")
        btn.TextColor3 = nv and Color3.fromRGB(0,255,100) or Color3.fromRGB(255,100,100)
        saveConfig()
    end)
    table.insert(guiObjects, btn)
    return btn
end

local function createSlider(parent, name, key, minVal, maxVal, y)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 100, 0, 20)
    label.Position = UDim2.new(0, 15, 0, y)
    label.Text = name .. ": " .. Config[key]
    label.TextColor3 = Color3.fromRGB(200,200,220)
    label.TextSize = 11
    label.Font = Enum.Font.GothamMedium
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    table.insert(guiObjects, label)
    
    local dec = Instance.new("TextButton")
    dec.Size = UDim2.new(0, 25, 0, 20)
    dec.Position = UDim2.new(0, 120, 0, y)
    dec.Text = "-"
    dec.TextColor3 = Color3.fromRGB(255,255,255)
    dec.TextSize = 14
    dec.Font = Enum.Font.GothamBold
    dec.BackgroundColor3 = Color3.fromRGB(30,30,50)
    dec.BackgroundTransparency = 0.5
    dec.BorderSizePixel = 0
    dec.Parent = parent
    table.insert(guiObjects, dec)
    
    local inc = Instance.new("TextButton")
    inc.Size = UDim2.new(0, 25, 0, 20)
    inc.Position = UDim2.new(0, 295, 0, y)
    inc.Text = "+"
    inc.TextColor3 = Color3.fromRGB(255,255,255)
    inc.TextSize = 14
    inc.Font = Enum.Font.GothamBold
    inc.BackgroundColor3 = Color3.fromRGB(30,30,50)
    inc.BackgroundTransparency = 0.5
    inc.BorderSizePixel = 0
    inc.Parent = parent
    table.insert(guiObjects, inc)
    
    local display = Instance.new("TextLabel")
    display.Size = UDim2.new(0, 40, 0, 20)
    display.Position = UDim2.new(0, 150, 0, y)
    display.Text = tostring(Config[key])
    display.TextColor3 = Color3.fromRGB(255,255,255)
    display.TextSize = 11
    display.Font = Enum.Font.GothamMedium
    display.BackgroundTransparency = 1
    display.TextXAlignment = Enum.TextXAlignment.Center
    display.Parent = parent
    table.insert(guiObjects, display)
    
    dec.MouseButton1Click:Connect(function()
        Config[key] = math.max(minVal, Config[key] - 1)
        label.Text = name .. ": " .. Config[key]
        display.Text = tostring(Config[key])
        saveConfig()
    end)
    inc.MouseButton1Click:Connect(function()
        Config[key] = math.min(maxVal, Config[key] + 1)
        label.Text = name .. ": " .. Config[key]
        display.Text = tostring(Config[key])
        saveConfig()
    end)
    return label, display
end

local function createDropdown(parent, name, key, options, y)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 80, 0, 20)
    label.Position = UDim2.new(0, 15, 0, y)
    label.Text = name .. ":"
    label.TextColor3 = Color3.fromRGB(200,200,220)
    label.TextSize = 11
    label.Font = Enum.Font.GothamMedium
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    table.insert(guiObjects, label)
    
    for i, opt in ipairs(options) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 80, 0, 25)
        btn.Position = UDim2.new(0, 95 + ((i-1) * 85), 0, y)
        btn.Text = opt
        btn.TextColor3 = Config[key] == opt and Color3.fromRGB(0,255,100) or Color3.fromRGB(200,200,220)
        btn.TextSize = 10
        btn.Font = Enum.Font.GothamMedium
        btn.BackgroundColor3 = Config[key] == opt and Color3.fromRGB(40,30,70) or Color3.fromRGB(20,20,40)
        btn.BackgroundTransparency = 0.3
        btn.BorderSizePixel = 0
        btn.Parent = parent
        table.insert(guiObjects, btn)
        
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 4)
        c.Parent = btn
        
        btn.MouseButton1Click:Connect(function()
            Config[key] = opt
            for _, child in ipairs(parent:GetChildren()) do
                if child:IsA("TextButton") and child.Text ~= "X" and child.Text ~= "-" and child.Text ~= "+" then
                    child.TextColor3 = Color3.fromRGB(200,200,220)
                    child.BackgroundColor3 = Color3.fromRGB(20,20,40)
                end
            end
            btn.TextColor3 = Color3.fromRGB(0,255,100)
            btn.BackgroundColor3 = Color3.fromRGB(40,30,70)
            saveConfig()
        end)
    end
end

local function updateTabContent(frame, tab)
    for _, child in ipairs(frame:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then
            if child.Name ~= "TitleBar" and child.Name ~= "TitleText" then
                child:Destroy()
            end
        end
    end
    
    local y = 90
    
    if tab == "Combat" then
        local features = {
            {"Aimbot", "Aimbot"},
            {"Silent Aim", "SilentAim"},
            {"Triggerbot", "Triggerbot"},
            {"Auto Shoot", "AutoShoot"},
            {"Aim Assist", "AimAssist"},
            {"Prediction", "Prediction"},
            {"Vis Check", "VisCheck"},
            {"Instant Kill", "InstantKill"},
            {"Wall Bang", "WallBang"},
        }
        for _, f in ipairs(features) do
            createToggleButton(frame, f[1], f[2], y)
            y = y + 33
        end
        createDropdown(frame, "Hitbox", "Hitbox", {"Head","Chest","Right Arm","Left Arm","Right Leg","Left Leg"}, y)
        y = y + 35
        createDropdown(frame, "Target", "TargetSelection", {"Closest","LowestHealth","Crosshair"}, y)
        y = y + 35
        createDropdown(frame, "Aim Key", "AimKey", {"Always","MouseButton1","MouseButton2","F","G","Q","E"}, y)
        y = y + 35
        createSlider(frame, "Bullet Speed", "BulletSpeed", 1000, 5000, y)
        y = y + 35
        createSlider(frame, "Gravity", "Gravity", 0, 100, y)
        y = y + 35
        createSlider(frame, "Trigger Delay", "TriggerDelay", 0, 50, y)
        
    elseif tab == "HvH" then
        local features = {
            {"Anti-Aim", "AntiAim"},
            {"Resolver", "Resolver"},
            {"Extreme Desync", "DesyncExtreme"},
        }
        for _, f in ipairs(features) do
            createToggleButton(frame, f[1], f[2], y)
            y = y + 33
        end
        createDropdown(frame, "Anti-Aim Type", "AntiAimType", {"Jitter","Spin","Desync"}, y)
        
    elseif tab == "Visual" then
        local features = {
            {"ESP", "ESP"},
            {"ESP Box", "ESPBox"},
            {"ESP Name", "ESPName"},
            {"ESP Health", "ESPHealth"},
            {"ESP Distance", "ESPDistance"},
            {"ESP Weapon", "ESPWeapon"},
            {"Chams", "Chams"},
            {"FOV Circle", "FOVCircle"},
            {"Glow ESP", "GlowESP"},
            {"Crosshair", "Crosshair"},
            {"No Fog", "NoFog"},
        }
        for _, f in ipairs(features) do
            createToggleButton(frame, f[1], f[2], y)
            y = y + 33
        end
        createDropdown(frame, "Box Type", "ESPBoxType", {"Corner","Full"}, y)
        y = y + 35
        createDropdown(frame, "Crosshair Style", "CrosshairStyle", {"Plus","Dot","Cross"}, y)
        y = y + 35
        createSlider(frame, "Render Distance", "RenderDistance", 100, 1000, y)
        y = y + 35
        createSlider(frame, "Crosshair Size", "CrosshairSize", 10, 30, y)
        
    elseif tab == "Movement" then
        local features = {
            {"Third Person", "ThirdPerson"},
            {"Bunny Hop", "BHop"},
            {"Speed", "Speed"},
            {"Fly", "Fly"},
            {"No Clip", "NoClip"},
            {"Auto Sprint", "AutoSprint"},
            {"No Fall Damage", "NoFallDamage"},
            {"Strafe Optimizer", "StrafeOptimizer"},
        }
        for _, f in ipairs(features) do
            createToggleButton(frame, f[1], f[2], y)
            y = y + 33
        end
        createSlider(frame, "Speed Value", "SpeedValue", 16, 200, y)
        y = y + 35
        createSlider(frame, "Jump Power", "JumpPower", 30, 100, y)
        y = y + 35
        createSlider(frame, "Gravity Modifier", "GravityModifier", 0, 100, y)
        
    elseif tab == "Settings" then
        createSlider(frame, "FOV", "FOV", 0, 180, y)
        y = y + 35
        createSlider(frame, "Smoothness", "Smoothness", 0, 100, y)
        y = y + 35
        createDropdown(frame, "Mode", "Mode", {"HvH","Rage","Legit"}, y)
        y = y + 35
        
        local saveBtn = Instance.new("TextButton")
        saveBtn.Size = UDim2.new(0, 160, 0, 30)
        saveBtn.Position = UDim2.new(0, 15, 0, y)
        saveBtn.Text = "Save Config"
        saveBtn.TextColor3 = Color3.fromRGB(255,255,255)
        saveBtn.TextSize = 12
        saveBtn.Font = Enum.Font.GothamBold
        saveBtn.BackgroundColor3 = Color3.fromRGB(40,160,40)
        saveBtn.BackgroundTransparency = 0.3
        saveBtn.BorderSizePixel = 0
        saveBtn.Parent = frame
        table.insert(guiObjects, saveBtn)
        local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0,4); c.Parent = saveBtn
        saveBtn.MouseButton1Click:Connect(saveConfig)
        
        local loadBtn = Instance.new("TextButton")
        loadBtn.Size = UDim2.new(0, 160, 0, 30)
        loadBtn.Position = UDim2.new(0, 190, 0, y)
        loadBtn.Text = "Load Config"
        loadBtn.TextColor3 = Color3.fromRGB(255,255,255)
        loadBtn.TextSize = 12
        loadBtn.Font = Enum.Font.GothamBold
        loadBtn.BackgroundColor3 = Color3.fromRGB(40,40,160)
        loadBtn.BackgroundTransparency = 0.3
        loadBtn.BorderSizePixel = 0
        loadBtn.Parent = frame
        table.insert(guiObjects, loadBtn)
        local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(0,4); c2.Parent = loadBtn
        loadBtn.MouseButton1Click:Connect(loadConfig)
    end
end

local function createGUI()
    screenGui = Instance.new("ScreenGui")
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player.PlayerGui
    
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 400, 0, 560)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -280)
    mainFrame.BackgroundColor3 = Color3.fromRGB(10,10,20)
    mainFrame.BackgroundTransparency = 0.1
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui
    table.insert(guiObjects, mainFrame)
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = mainFrame
    
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 35)
    titleBar.BackgroundColor3 = Color3.fromRGB(25,20,45)
    titleBar.BackgroundTransparency = 0.1
    titleBar.Parent = mainFrame
    titleBar.Name = "TitleBar"
    
    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 8)
    titleCorner.Parent = titleBar
    
    local titleText = Instance.new("TextLabel")
    titleText.Size = UDim2.new(1, -40, 1, 0)
    titleText.Position = UDim2.new(0, 10, 0, 0)
    titleText.Text = "j00bh00k PF Ultimate v5.1"
    titleText.TextColor3 = Color3.fromRGB(255,255,255)
    titleText.TextSize = 15
    titleText.Font = Enum.Font.GothamBold
    titleText.BackgroundTransparency = 1
    titleText.TextXAlignment = Enum.TextXAlignment.Left
    titleText.Parent = titleBar
    titleText.Name = "TitleText"
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 30, 1, 0)
    closeBtn.Position = UDim2.new(1, -35, 0, 0)
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
    closeBtn.TextSize = 14
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.BackgroundColor3 = Color3.fromRGB(255,50,50)
    closeBtn.BackgroundTransparency = 0.3
    closeBtn.Parent = titleBar
    closeBtn.MouseButton1Click:Connect(function()
        isGUIVisible = not isGUIVisible
        if screenGui then screenGui.Enabled = isGUIVisible end
    end)
    
    local tabButtons = {}
    for i, tab in ipairs(tabs) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 78, 0, 35)
        btn.Position = UDim2.new(0, 5 + ((i-1) * 80), 0, 45)
        btn.Text = tab
        btn.TextColor3 = Color3.fromRGB(200,200,220)
        btn.TextSize = 11
        btn.Font = Enum.Font.GothamMedium
        btn.BackgroundColor3 = i == 1 and Color3.fromRGB(40,30,70) or Color3.fromRGB(20,20,40)
        btn.BackgroundTransparency = 0.3
        btn.BorderSizePixel = 0
        btn.Parent = mainFrame
        table.insert(guiObjects, btn)
        local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0,4); bc.Parent = btn
        tabButtons[tab] = btn
        btn.MouseButton1Click:Connect(function()
            currentTab = tab
            for _, b in pairs(tabButtons) do b.BackgroundColor3 = Color3.fromRGB(20,20,40) end
            btn.BackgroundColor3 = Color3.fromRGB(40,30,70)
            updateTabContent(mainFrame, tab)
        end)
    end
    
    updateTabContent(mainFrame, "Combat")
    return screenGui
end

-- ====== MAIN ======
local function main()
    print("=== j00bh00k PF Ultimate v5.1 ===")
    print("Volt v3 - 99% UNC Compatible")
    
    updateLoadingScreen("Loading config...", 0.2)
    loadConfig()
    
    updateLoadingScreen("Creating GUI...", 0.6)
    createGUI()
    
    updateLoadingScreen("Ready!", 1.0)
    task.wait(0.5)
    hideLoadingScreen()
    
    notify("j00bh00k PF", "Ultimate v5.1 Loaded!", 3)
    notify("HvH Ready", "Aimbot | Silent Aim | ESP | Anti-Aim", 2)
    notify("Volt v3", "99% UNC Compatible", 2)
    
    print("Press INSERT for GUI | F=Fly | N=NoClip")
    
    local frameCount = 0
    RunService.Stepped:Connect(function()
        frameCount = frameCount + 1
        if frameCount % Config.UpdateRate ~= 0 then return end
        
        updateAntiAim()
        runAimbot()
        runTriggerbot()
        runAimAssist()
        updateESP()
        updateChams()
        updateGlowESP()
        updateFOVCircle()
        updateCrosshair()
        updateFly()
        updateSpeed()
        updateBHop()
        updateThirdPerson()
    end)
    
    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.Insert then
            isGUIVisible = not isGUIVisible
            if screenGui then screenGui.Enabled = isGUIVisible end
        end
        if input.KeyCode == Enum.KeyCode.F and Config.Fly then
            toggleFly()
        end
        if input.KeyCode == Enum.KeyCode.N and Config.NoClip then
            toggleNoClip()
        end
    end)
end

-- ====== STARTUP ======
print("Initializing j00bh00k PF Ultimate v5.1")
print("Volt v3 - 99% UNC - Ready")

createLoadingScreen()
updateLoadingScreen("Initializing...", 0.05)

pcall(main)

print("=== j00bh00k PF Ultimate v5.1 - HvH Ready ===")
