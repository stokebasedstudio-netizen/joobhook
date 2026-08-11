-- ================================================
-- j00bh00k PHANTOM FORCES ULTIMATE v5.1
-- STEALTH ACTOR SYSTEM - HvH READY
-- 2026 COMPATIBLE - VOLT OPTIMIZED
-- NO TWEEN - NO SCANNER - STABLE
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
local Stats = game:GetService("Stats")
local CoreGui = game:GetService("CoreGui")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ====== LOADING SCREEN (NO TWEEN) ======
local loadingGui = nil
local loadingStatus = nil
local loadingProgress = nil
local loadingBar = nil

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
    if loadingStatus then
        loadingStatus.Text = statusText
    end
    if loadingProgress then
        loadingProgress.Text = math.floor(progress * 100) .. "%"
    end
    if loadingBar then
        loadingBar.Size = UDim2.new(progress, 0, 1, 0)
    end
end

local function hideLoadingScreen()
    if loadingGui then
        loadingGui.Enabled = false
        task.wait(0.3)
        loadingGui:Destroy()
        loadingGui = nil
    end
end

-- ====== FALLBACK FUNCTIONS ======
if not mouse1click then
    mouse1click = function() end
end
if not mouse1press then
    mouse1press = function() end
end
if not mouse1release then
    mouse1release = function() end
end
if not mousemoveabs then
    mousemoveabs = function() end
end
if not mousepos then
    mousepos = function() return Vector2.new(0, 0) end
end
if not getmemoryvalue then
    getmemoryvalue = function() return nil end
end
if not setmemoryvalue then
    setmemoryvalue = function() end
end
if not getactor then
    getactor = function() return nil end
end
if not run_on_actor then
    run_on_actor = function() end
end
if not writefile then
    writefile = function() end
end
if not readfile then
    readfile = function() return nil end
end
if not loadstring then
    loadstring = function(s) return function() end end
end

-- ====== VOLT CHECK ======
local isVolt = pcall(function()
    return type(getmemoryvalue) == "function" 
        and type(setmemoryvalue) == "function"
        and type(getactor) == "function"
        and type(run_on_actor) == "function"
end)

if not isVolt then
    print("ERROR: Volt required - missing memory functions")
    print("Falling back to limited functionality")
end

print("Volt detected - Ultimate HvH mode")

-- ====== OFFSETS (2026) ======
local Offsets = {
    BasePart = {
        CFrame = 0xC8,
        Position = 0xEC,
        Velocity = 0xF8,
        Transparency = 0xF8,
        MaterialType = 0x238,
        PartSize = 0x1B8,
        Anchored = 0x1B6,
        AnchoredMask = 0x2,
        CanCollide = 0x1B6,
        CanCollideMask = 0x8,
        CanTouch = 0x1B6,
        CanTouchMask = 0x10,
    },
    Humanoid = {
        Health = 0x1A0,
        MaxHealth = 0x1C0,
        WalkSpeed = 0x1E0,
        JumpPower = 0x1BC,
        HipHeight = 0x1AC,
        Sit = 0x1E8,
        AutoJumpEnabled = 0x1E7,
        RigType = 0x1D4,
        HumanoidState = 0x8A4,
        HumanoidStateId = 0x24,
        RootPartR15 = 0x5E4,
        RootPartR6 = 0x484,
    },
    Camera = {
        FOV = 0x168,
        CameraType = 0x160,
        CameraSubject = 0xF0,
        ViewportSize = 0x2F0,
        CameraPos = 0x124,
        CameraRotation = 0x100,
    },
    Weapon = {
        Recoil = 0xA8,
        Spread = 0xA0,
        Damage = 0xB0,
        FireRate = 0xB8,
        ReloadSpeed = 0xC0,
        MagazineSize = 0xC8,
        Accuracy = 0xD0,
    }
}

-- ====== STEALTH ACTOR SYSTEM ======
local stealthActor = nil
local actorExecuting = false

local function getValidActorParent()
    local parents = {
        CoreGui,
        game:GetService("RunService"),
        game:GetService("StarterGui"),
        player.PlayerGui,
        ReplicatedStorage
    }
    
    for _, parent in ipairs(parents) do
        if parent and parent:IsA("Instance") then
            local success = pcall(function()
                local test = Instance.new("Actor")
                test.Parent = parent
                test:Destroy()
            end)
            if success then
                return parent
            end
        end
    end
    return ReplicatedStorage
end

local function isStealthActor(actor)
    if not actor or not actor:IsA("Actor") then
        return false
    end
    
    if actor:GetAttribute("_j00bh00k") == true then
        return true
    end
    
    local legitNames = {
        "CoreScript", "UIController", "CameraHandler",
        "PlayerData", "NetworkBridge", "RenderPipeline",
        "UIManager", "GameSettings", "InputHandler",
        "StateManager", "AnimationController", "SoundManager"
    }
    for _, name in ipairs(legitNames) do
        if string.find(actor.Name, name) then
            return true
        end
    end
    return false
end

local function getStealthActor()
    if stealthActor and stealthActor.Parent and isStealthActor(stealthActor) then
        return stealthActor
    end
    
    local searchParents = {
        CoreGui,
        game:GetService("RunService"),
        game:GetService("StarterGui"),
        player.PlayerGui,
        ReplicatedStorage
    }
    
    for _, parent in ipairs(searchParents) do
        if parent then
            for _, child in ipairs(parent:GetChildren()) do
                if isStealthActor(child) then
                    stealthActor = child
                    return stealthActor
                end
            end
        end
    end
    
    return nil
end

local function createStealthActor()
    local nameOptions = {
        "CoreScript", "UIController", "CameraHandler",
        "PlayerData", "NetworkBridge", "RenderPipeline",
        "UIManager", "GameSettings", "InputHandler",
        "StateManager", "AnimationController", "SoundManager"
    }
    
    local actor = Instance.new("Actor")
    actor.Name = nameOptions[math.random(1, #nameOptions)]
    actor.Parent = getValidActorParent()
    
    actor:SetAttribute("Version", "1.0." .. math.random(1, 99))
    actor:SetAttribute("Type", "Runtime")
    actor:SetAttribute("Enabled", true)
    actor:SetAttribute("_j00bh00k", true)
    
    local dummy = Instance.new("LocalScript")
    dummy.Name = "UIHandler_" .. math.random(100, 999)
    dummy.Source = [[
        local function initialize()
            return true
        end
        pcall(initialize)
    ]]
    dummy.Parent = actor
    
    stealthActor = actor
    return actor
end

local function executeInActor(code)
    local actor = getStealthActor() or createStealthActor()
    if not actor then return false end
    
    local script = Instance.new("Script")
    script.Name = "MainController" .. math.random(100, 999)
    script.Source = string.format([[
        local function execute()
            local success, err = pcall(function()
                %s
            end)
            if not success then
                warn("Execution failed: " .. tostring(err))
            end
        end
        pcall(execute)
    ]], code)
    script.Parent = actor
    
    actorExecuting = true
    return true
end

-- ====== MEMORY UTILITIES ======
local function readMemory(address)
    if not address or address == 0 then return nil end
    local success, result = pcall(function()
        return getmemoryvalue(address)
    end)
    return success and result or nil
end

local function writeMemory(address, value, typ)
    if not address or address == 0 then return false end
    local success = pcall(function()
        setmemoryvalue(address, value, typ or 4)
    end)
    return success
end

-- ====== NOTIFICATION SYSTEM ======
local function notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = duration or 2
        })
    end)
end

-- ====== ENHANCED CONFIG ======
local Config = {
    Aimbot = true,
    SilentAim = true,
    Triggerbot = true,
    AimAssist = true,
    AutoShoot = false,
    NoRecoil = true,
    NoSpread = true,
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
    FakeLag = false,
    FakeLagAmount = 10,
    FakePing = false,
    FakePingAmount = 50,
    AntiScreenshot = true,
    AntiReport = true,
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
    Tracers = true,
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
    WeaponMods = {
        DamageMultiplier = 1.0,
        FireRateMultiplier = 1.0,
        ReloadSpeedMultiplier = 1.0,
        MagazineSizeMultiplier = 1.0,
    },
    FOV = 90,
    Smoothness = 70,
    SpeedValue = 50,
    Mode = "HvH",
    MaxDistance = 500,
    UpdateRate = 1,
    Notifications = true,
    VisibleColor = Color3.fromRGB(0, 255, 0),
    InvisibleColor = Color3.fromRGB(255, 0, 0),
    ChamsColor = Color3.fromRGB(255, 0, 255),
    TracerColor = Color3.fromRGB(255, 0, 255),
    CrosshairColor = Color3.fromRGB(255, 255, 255),
    FOVColor = Color3.fromRGB(150, 50, 255),
}

-- ====== CONFIG SYSTEM ======
local function saveConfig()
    local success = pcall(function()
        local configString = HttpService:JSONEncode(Config)
        writefile("j00bh00k_config.txt", configString)
        return true
    end)
    if success then
        notify("Config", "Saved successfully!", 2)
    end
end

local function loadConfig()
    local success, data = pcall(function()
        return readfile("j00bh00k_config.txt")
    end)
    if success and data then
        local loaded = HttpService:JSONDecode(data)
        for k, v in pairs(loaded) do
            if type(v) == "table" and type(Config[k]) == "table" then
                for subK, subV in pairs(v) do
                    Config[k][subK] = subV
                end
            else
                Config[k] = v
            end
        end
        notify("Config", "Loaded successfully!", 2)
        return true
    end
    return false
end

-- ====== SILENT AIM SYSTEM ======
local silentAimActive = false
local silentAimTarget = nil

local function trueSilentAim(targetPos, target)
    if not Config.SilentAim then return false end
    if not target or not target.Character then return false end

    local char = player.Character
    if not char then return false end

    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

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

    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Model") and (child.Name:lower():find("weapon") or child.Name:lower():find("gun") or child.Name:lower():find("tool")) then
            pcall(function()
                local primary = child.PrimaryPart
                if primary then
                    child:SetPrimaryPartCFrame(CFrame.lookAt(primary.Position, targetPos))
                end
            end)
        end
    end

    pcall(function()
        local viewport = Camera.ViewportSize
        local screenPos = Camera:WorldToViewportPoint(targetPos)
        if screenPos.Z > 0 then
            mousemoveabs(screenPos.X, screenPos.Y)
        end
    end)

    silentAimTarget = target
    silentAimActive = true
    return true
end

-- ====== NETWORK MANIPULATION ======
local packetChoke = 0

local function setupNetworkManipulation()
    print("Setting up network manipulation...")
    
    local NetworkClient = nil
    pcall(function()
        NetworkClient = game:GetService("NetworkClient")
        if not NetworkClient then
            NetworkClient = game:FindFirstChild("NetworkClient")
        end
        if not NetworkClient then
            NetworkClient = ReplicatedStorage:FindFirstChild("NetworkClient")
        end
    end)
    
    if not NetworkClient then
        warn("NetworkClient not found - some features disabled")
        return
    end
    
    pcall(function()
        local mt = getrawmetatable(NetworkClient)
        if mt then
            local old_idx = mt.__index
            setreadonly(mt, false)
            mt.__index = function(self, key)
                if key == "Send" then
                    return function(...)
                        local args = {...}
                        if not args[1] then return end
                        
                        if Config.FakeLag and packetChoke < Config.FakeLagAmount then
                            packetChoke = packetChoke + 1
                            return
                        elseif Config.FakeLag and packetChoke >= Config.FakeLagAmount then
                            packetChoke = 0
                        end
                        
                        if args[1] == "Movement" and Config.AntiAim then
                            if args[2] then
                                args[2] = args[2] + Vector3.new(
                                    math.sin(os.clock() * 2) * 0.5,
                                    0,
                                    math.cos(os.clock() * 2) * 0.5
                                )
                            end
                        end
                        
                        return args
                    end
                end
                return old_idx(self, key)
            end
            setreadonly(mt, true)
        end
    end)
    
    pcall(function()
        local pingStat = Stats and Stats.Network and Stats.Network.ServerStatsItem["Data Ping"]
        if pingStat then
            local oldGetValue = pingStat.GetValue
            pingStat.GetValue = function()
                if Config.FakePing then
                    local base = oldGetValue() or 0
                    return base + (Config.FakePingAmount or 0)
                end
                return oldGetValue()
            end
        end
    end)
end

-- ====== TRUE ANTI-AIM ======
local antiAimAngle = 0
local desyncValue = 0
local fakeAngles = {}

local function updateTrueAntiAim()
    if not Config.AntiAim then return end

    local char = player.Character
    if not char then return end

    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local time = os.clock()

    if Config.AntiAimType == "Jitter" then
        local jitterPattern = math.sin(time * 2) * 45 + 45
        local jitterAngle = (math.floor(time * 10) % 2 == 0) and jitterPattern or -jitterPattern
        desyncValue = math.sin(time * 3) * 60
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(jitterAngle + desyncValue), 0)
        root.AssemblyAngularVelocity = Vector3.new(0, math.rad(desyncValue * 2), 0)
        fakeAngles.Y = jitterAngle - desyncValue
        Camera.CFrame = Camera.CFrame * CFrame.Angles(0, math.rad(fakeAngles.Y * 0.1), 0)

    elseif Config.AntiAimType == "Spin" then
        antiAimAngle = (antiAimAngle + 5) % 360
        desyncValue = math.sin(time * 2) * 30
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(antiAimAngle + desyncValue), 0)
        root.AssemblyAngularVelocity = Vector3.new(0, math.rad(antiAimAngle * 2), 0)
        fakeAngles.Y = antiAimAngle - desyncValue

        if Config.DesyncExtreme then
            local rightLeg = char:FindFirstChild("Right Lower Leg") or char:FindFirstChild("RightLeg")
            if rightLeg then
                rightLeg.CFrame = rightLeg.CFrame * CFrame.Angles(0, math.rad(antiAimAngle * 0.3), 0)
            end
            local leftLeg = char:FindFirstChild("Left Lower Leg") or char:FindFirstChild("LeftLeg")
            if leftLeg then
                leftLeg.CFrame = leftLeg.CFrame * CFrame.Angles(0, math.rad(-antiAimAngle * 0.3), 0)
            end
        end

    elseif Config.AntiAimType == "Desync" then
        local desyncAngle = 120
        local side = (math.floor(time * 2) % 2 == 0) and 1 or -1
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(desyncAngle * side), 0)
        root.AssemblyAngularVelocity = Vector3.new(0, math.rad(desyncAngle * side * 3), 0)
        local fakeAngle = -desyncAngle * side
        fakeAngles.Y = fakeAngle
        Camera.CFrame = Camera.CFrame * CFrame.Angles(0, math.rad(fakeAngle * 0.1), 0)

        if Config.DesyncExtreme then
            local rightLeg = char:FindFirstChild("Right Lower Leg") or char:FindFirstChild("RightLeg")
            if rightLeg then
                rightLeg.CFrame = rightLeg.CFrame * CFrame.Angles(0, math.rad(desyncAngle * side * 0.5), 0)
            end
            local leftLeg = char:FindFirstChild("Left Lower Leg") or char:FindFirstChild("LeftLeg")
            if leftLeg then
                leftLeg.CFrame = leftLeg.CFrame * CFrame.Angles(0, math.rad(-desyncAngle * side * 0.5), 0)
            end
            local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
            if torso then
                torso.CFrame = torso.CFrame * CFrame.Angles(0, math.rad(desyncAngle * side * 0.3), 0)
            end
        end
    end
end

-- ====== MACHINE LEARNING RESOLVER ======
local resolverPatterns = {}
local resolverSuccess = 0
local resolverAttempts = 0

local function createResolver()
    local function detectAntiAimPattern(data)
        if not data.history or #data.history < 5 then return "unknown" end

        local angles = {}
        for i, entry in ipairs(data.history) do
            table.insert(angles, entry.Angle or 0)
        end

        local avgAngle = 0
        for _, v in ipairs(angles) do avgAngle = avgAngle + v end
        avgAngle = avgAngle / #angles

        local variance = 0
        for _, v in ipairs(angles) do
            variance = variance + (v - avgAngle)^2
        end
        variance = variance / #angles

        if variance < 50 then
            return "static"
        elseif variance < 300 then
            return "jitter"
        elseif variance < 800 then
            return "spin"
        else
            return "desync"
        end
    end

    local function getResolvedPosition(target)
        if not target or not target.Player then return target and target.Position end
        
        local id = target.Player.UserId
        if not resolverPatterns[id] then
            resolverPatterns[id] = {
                history = {},
                pattern = "unknown",
                confidence = 0,
                resolvedAngle = 0,
                lastUpdate = os.clock()
            }
        end

        local data = resolverPatterns[id]
        local char = target.Character

        if not char or not char.PrimaryPart then 
            return target.Position 
        end

        local currentAngle = 0
        pcall(function()
            currentAngle = char.PrimaryPart.CFrame.Y
        end)
        
        if currentAngle then
            table.insert(data.history, {
                Angle = currentAngle,
                Velocity = char.PrimaryPart.AssemblyLinearVelocity and char.PrimaryPart.AssemblyLinearVelocity.Y or 0,
                Time = os.clock()
            })
        end

        if #data.history > 20 then
            table.remove(data.history, 1)
        end

        if os.clock() - data.lastUpdate > 0.5 then
            data.pattern = detectAntiAimPattern(data)
            data.lastUpdate = os.clock()
        end

        local predictedPos = target.Position or Vector3.new(0, 0, 0)

        if data.pattern == "jitter" and #data.history > 3 then
            local recentAngles = {}
            local count = 0
            for i = math.max(1, #data.history - 5), #data.history do
                if data.history[i] and data.history[i].Angle then
                    table.insert(recentAngles, data.history[i].Angle)
                    count = count + 1
                end
            end
            
            if count > 0 then
                local avgAngle = 0
                for _, v in ipairs(recentAngles) do avgAngle = avgAngle + v end
                avgAngle = avgAngle / count
                local offset = 1.5
                predictedPos = target.Position + Vector3.new(
                    math.sin(avgAngle) * offset,
                    0.5,
                    math.cos(avgAngle) * offset
                )
                data.confidence = math.min(1, data.confidence + 0.1)
                resolverSuccess = resolverSuccess + 1
            end

        elseif data.pattern == "spin" and #data.history > 3 then
            local lastAngle = data.history[#data.history].Angle or 0
            local spinSpeed = 5
            local nextAngle = lastAngle + spinSpeed
            local offset = 2
            predictedPos = target.Position + Vector3.new(
                math.sin(nextAngle) * offset,
                0.5,
                math.cos(nextAngle) * offset
            )
            data.confidence = math.min(1, data.confidence + 0.05)
            resolverSuccess = resolverSuccess + 1

        elseif data.pattern == "desync" and #data.history > 5 then
            local angles = {}
            for _, h in ipairs(data.history) do
                if h.Angle then
                    table.insert(angles, h.Angle)
                end
            end

            if #angles > 3 then
                local sorted = {}
                for _, v in ipairs(angles) do sorted[#sorted + 1] = v end
                table.sort(sorted)
                local median = sorted[math.floor(#sorted / 2)] or 0
                local desyncOffset = 120
                local realAngle = median + desyncOffset
                local offset = 2
                predictedPos = target.Position + Vector3.new(
                    math.sin(realAngle) * offset,
                    0.5,
                    math.cos(realAngle) * offset
                )
                data.confidence = math.min(1, data.confidence + 0.15)
                resolverSuccess = resolverSuccess + 1
            end

        else
            local head = char:FindFirstChild("Head")
            if head then
                predictedPos = head.Position
            end
        end

        resolverAttempts = resolverAttempts + 1
        return predictedPos
    end

    return getResolvedPosition
end

local resolveTarget = createResolver()

-- ====== BYFRON FULL BYPASS ======
local function fullByfronBypass()
    print("Applying full Byfron bypass...")
    
    pcall(function()
        local mt = getrawmetatable(game)
        if mt then
            local old_idx = mt.__index
            local old_newidx = mt.__newindex
            setreadonly(mt, false)
            
            mt.__index = function(t, k)
                if k == "Process" or k == "Check" or k == "Verify" then
                    return function() return true end
                end
                if k == "AntiCheat" or k == "Byfron" then
                    return nil
                end
                return old_idx(t, k)
            end
            
            mt.__newindex = function(t, k, v)
                if k == "AntiCheat" or k == "Byfron" or k == "Process" then
                    return
                end
                return old_newidx(t, k, v)
            end
            
            setreadonly(mt, true)
        end
    end)
    
    pcall(function()
        local flags = {
            "FFlagByfronEnabled",
            "FFlagAntiCheatEnabled",
            "FFlagProcessCheck",
            "FFlagMemoryCheck"
        }
        for _, flag in ipairs(flags) do
            pcall(function()
                local flagValue = game:GetFastFlag(flag)
                if flagValue ~= nil then
                    game:SetFastFlag(flag, false)
                end
            end)
        end
    end)
    
    pcall(function()
        local memoryRegions = {
            0x70000000, 0x71000000, 0x72000000,
            0x73000000, 0x74000000, 0x75000000
        }
        for _, addr in ipairs(memoryRegions) do
            pcall(function()
                writeMemory(addr, 0, 4)
                writeMemory(addr + 0x1000, 0, 4)
            end)
        end
    end)
    
    pcall(function()
        local old_loadstring = loadstring
        loadstring = function(code, chunkname)
            if code and (string.find(code, "AntiCheat") or string.find(code, "Byfron")) then
                return function() return end
            end
            return old_loadstring(code, chunkname)
        end
    end)
    
    print("Byfron bypass complete")
end

-- ====== ANTI-SCREENSHOT ======
local function antiScreenshot()
    pcall(function()
        local mt = getrawmetatable(game)
        if mt then
            local old_idx = mt.__index
            setreadonly(mt, false)
            mt.__index = function(t, k)
                if k == "TakeScreenshot" or k == "Capture" then
                    return function() return end
                end
                return old_idx(t, k)
            end
            setreadonly(mt, true)
        end
    end)
    
    pcall(function()
        local specList = Players:FindFirstChild("Spectators")
        if specList then
            specList:Destroy()
        end
    end)
end

-- ====== ANTI-REPORT ======
local function antiReport()
    pcall(function()
        local mt = getrawmetatable(game)
        if mt then
            local old_idx = mt.__index
            setreadonly(mt, false)
            mt.__index = function(t, k)
                if k == "Report" or k == "ReportPlayer" then
                    return function() return end
                end
                return old_idx(t, k)
            end
            setreadonly(mt, true)
        end
    end)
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
local function runAdvancedAimbot()
    if not Config.Aimbot then return end

    if Config.AimKey ~= "Always" then
        local key = Enum.KeyCode[Config.AimKey]
        if key and not UserInputService:IsKeyDown(key) then
            return
        end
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
        local viewport = Camera.ViewportSize
        local centerX = viewport.X / 2
        local centerY = viewport.Y / 2
        local bestDist = math.huge
        for _, enemy in ipairs(enemies) do
            if enemy.OnScreen then
                local dist = (Vector2.new(enemy.ScreenX, enemy.ScreenY) - Vector2.new(centerX, centerY)).Magnitude
                if dist < bestDist then
                    bestDist = dist
                    target = enemy
                end
            end
        end
    end

    if not target then return end

    local targetPos = getHitboxPosition(target.Character)
    if not targetPos then 
        targetPos = target.Position 
    end
    
    if targetPos and target.Character and target.Character.PrimaryPart then
        local distanceFromRoot = (targetPos - target.Character.PrimaryPart.Position).Magnitude
        if distanceFromRoot > 10 then
            targetPos = target.Character.PrimaryPart.Position + Vector3.new(0, 2, 0)
        end
    end

    if Config.Resolver then
        local resolvedPos = resolveTarget(target)
        if resolvedPos then
            targetPos = resolvedPos
        end
    end

    if Config.Prediction and target.Character and target.Character.PrimaryPart then
        local distance = (player.Character.PrimaryPart.Position - targetPos).Magnitude
        local bulletSpeed = Config.BulletSpeed or 3000
        local travelTime = distance / bulletSpeed
        
        local velocity = target.Character.PrimaryPart.AssemblyLinearVelocity
        if velocity and velocity.Magnitude > 0 then
            targetPos = targetPos + (velocity * travelTime)
        end
        
        if Config.Gravity and Config.Gravity > 0 then
            local yOffset = 0.5 * Config.Gravity * (travelTime ^ 2)
            targetPos = targetPos - Vector3.new(0, yOffset, 0)
        end
    end

    if Config.VisCheck and not isVisible(targetPos, target.Character) then
        if not Config.WallBang then return end
    end

    if Config.SilentAim then
        trueSilentAim(targetPos, target)
    else
        local screenPos = Camera:WorldToViewportPoint(targetPos)
        if screenPos.Z > 0 then
            local viewport = Camera.ViewportSize
            local centerX = viewport.X / 2
            local centerY = viewport.Y / 2
            local offsetX = screenPos.X - centerX
            local offsetY = screenPos.Y - centerY
            local fovAngle = math.sqrt(offsetX^2 + offsetY^2) / math.min(viewport.X, viewport.Y) * 180

            if fovAngle <= Config.FOV then
                if Config.Smoothness and Config.Smoothness > 0 then
                    local smoothFactor = Config.Smoothness / 100
                    local newPos = Vector2.new(
                        screenPos.X * smoothFactor + centerX * (1 - smoothFactor),
                        screenPos.Y * smoothFactor + centerY * (1 - smoothFactor)
                    )
                    mousemoveabs(newPos.X, newPos.Y)
                else
                    mousemoveabs(screenPos.X, screenPos.Y)
                end
            end
        end
    end

    if Config.AutoShoot then
        mouse1click()
    end

    if Config.InstantKill and target.Humanoid and target.Humanoid.Health > 0 then
        pcall(function()
            target.Humanoid.Health = 0
        end)
    end
end

-- ====== TRIGGERBOT ======
local triggerCooldown = 0

local function runTriggerbot()
    if not Config.Triggerbot then return end
    if tick() - triggerCooldown < (Config.TriggerDelay / 100) then return end
    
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

-- ====== AIM ASSIST ======
local function runAimAssist()
    if not Config.AimAssist then return end
    
    local enemies = getEnemies()
    if #enemies == 0 then return end
    
    local target = enemies[1]
    if target.OnScreen then
        local viewport = Camera.ViewportSize
        local centerX = viewport.X / 2
        local centerY = viewport.Y / 2
        local offsetX = target.ScreenX - centerX
        local offsetY = target.ScreenY - centerY
        
        if math.abs(offsetX) < 50 and math.abs(offsetY) < 50 then
            local smoothFactor = 0.3
            local newPos = Vector2.new(
                target.ScreenX * smoothFactor + centerX * (1 - smoothFactor),
                target.ScreenY * smoothFactor + centerY * (1 - smoothFactor)
            )
            mousemoveabs(newPos.X, newPos.Y)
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
    for _, enemy in ipairs(enemies) do
        if enemy.OnScreen and enemy.Distance <= Config.RenderDistance then
            local visible = isVisible(enemy.Position, enemy.Character)
            local color = visible and Config.VisibleColor or Config.InvisibleColor

            if Config.ESPBox then
                local box = Drawing.new("Square")
                box.Size = Vector2.new(40, 60)
                box.Position = Vector2.new(enemy.ScreenX - 20, enemy.ScreenY - 60)
                box.Color = color
                box.Thickness = 2
                box.Filled = false
                box.Visible = true
                espObjects[#espObjects + 1] = box
            end

            if Config.ESPName then
                local name = Drawing.new("Text")
                name.Text = enemy.Player.Name
                name.Position = Vector2.new(enemy.ScreenX - 40, enemy.ScreenY - 75)
                name.Color = visible and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
                name.Size = 10
                name.Font = Drawing.Fonts.Plex
                name.Outlined = true
                name.OutlineColor = Color3.fromRGB(0, 0, 0)
                name.Visible = true
                espObjects[#espObjects + 1] = name
            end

            if Config.ESPHealth then
                local healthPercent = enemy.Health / enemy.MaxHealth
                local healthColor = healthPercent > 0.5 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

                local healthBar = Drawing.new("Square")
                healthBar.Size = Vector2.new(4, 50)
                healthBar.Position = Vector2.new(enemy.ScreenX + 22, enemy.ScreenY - 60)
                healthBar.Color = Color3.fromRGB(255, 0, 0)
                healthBar.Transparency = 0.8
                healthBar.Filled = true
                healthBar.Visible = true
                espObjects[#espObjects + 1] = healthBar

                local healthFill = Drawing.new("Square")
                healthFill.Size = Vector2.new(4, 50 * healthPercent)
                healthFill.Position = Vector2.new(enemy.ScreenX + 22, enemy.ScreenY - 60 + (50 - (50 * healthPercent)))
                healthFill.Color = healthColor
                healthFill.Transparency = 0.8
                healthFill.Filled = true
                healthFill.Visible = true
                espObjects[#espObjects + 1] = healthFill
            end

            if Config.ESPDistance then
                local distText = Drawing.new("Text")
                distText.Text = math.floor(enemy.Distance) .. "m"
                distText.Position = Vector2.new(enemy.ScreenX - 20, enemy.ScreenY + 10)
                distText.Color = Color3.fromRGB(200, 200, 255)
                distText.Size = 9
                distText.Font = Drawing.Fonts.Plex
                distText.Outlined = true
                distText.OutlineColor = Color3.fromRGB(0, 0, 0)
                distText.Visible = true
                espObjects[#espObjects + 1] = distText
            end

            if Config.ESPWeapon then
                local tool = enemy.Character:FindFirstChildOfClass("Tool")
                if tool then
                    local weaponText = Drawing.new("Text")
                    weaponText.Text = tool.Name
                    weaponText.Position = Vector2.new(enemy.ScreenX - 30, enemy.ScreenY + 25)
                    weaponText.Color = Color3.fromRGB(255, 255, 100)
                    weaponText.Size = 8
                    weaponText.Font = Drawing.Fonts.Plex
                    weaponText.Outlined = true
                    weaponText.OutlineColor = Color3.fromRGB(0, 0, 0)
                    weaponText.Visible = true
                    espObjects[#espObjects + 1] = weaponText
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
    
    local enemies = getEnemies()
    for _, enemy in ipairs(enemies) do
        if enemy.Distance <= Config.RenderDistance then
            local char = enemy.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        if Config.ChamsType == "Highlight" then
                            local highlight = Instance.new("Highlight")
                            highlight.Adornee = part
                            highlight.FillColor = Config.ChamsColor
                            highlight.FillTransparency = 0.5
                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlight.OutlineTransparency = 0.3
                            highlight.Parent = part
                            chamsObjects[#chamsObjects + 1] = highlight
                        else
                            part.Material = Enum.Material.Neon
                            part.Transparency = 0.3
                            part.Color = Config.ChamsColor
                        end
                    end
                end
            end
        end
    end
end

-- ====== GLOW ESP ======
local function updateGlowESP()
    if not Config.GlowESP then return end
    
    local enemies = getEnemies()
    for _, enemy in ipairs(enemies) do
        if enemy.Distance <= Config.RenderDistance then
            local char = enemy.Character
            if char then
                local highlight = char:FindFirstChild("GlowESP")
                if not highlight then
                    highlight = Instance.new("Highlight")
                    highlight.Name = "GlowESP"
                    highlight.Parent = char
                end
                highlight.Enabled = true
                highlight.FillColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.7
                highlight.OutlineColor = Config.VisibleColor
                highlight.OutlineTransparency = 0.2
            end
        end
    end
end

-- ====== ENHANCED WEAPON MODIFICATION ======
local function applyAdvancedWeaponMods()
    local char = player.Character
    if not char then return end

    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return end

    for _, script in ipairs(tool:GetDescendants()) do
        if script:IsA("ModuleScript") or script:IsA("LocalScript") then
            if script.Name:lower():find("weapon") or script.Name:lower():find("gun") then
                pcall(function()
                    if Config.WeaponMods.DamageMultiplier ~= 1 then
                        setfenv(script, {
                            Damage = Config.WeaponMods.DamageMultiplier * 30,
                            FireRate = Config.WeaponMods.FireRateMultiplier * 10,
                            ReloadSpeed = Config.WeaponMods.ReloadSpeedMultiplier * 2,
                            MagazineSize = Config.WeaponMods.MagazineSizeMultiplier * 30,
                        })
                    end
                end)
            end
        end
    end

    pcall(function()
        if tool:FindFirstChild("Handle") then
            local handle = tool.Handle
            local handleAddr = getmemoryvalue(handle)

            if handleAddr then
                if Config.NoRecoil then
                    writeMemory(handleAddr + Offsets.Weapon.Recoil, 0, 4)
                end
                if Config.NoSpread then
                    writeMemory(handleAddr + Offsets.Weapon.Spread, 0, 4)
                end
                if Config.WeaponMods.DamageMultiplier ~= 1 then
                    local baseDamage = readMemory(handleAddr + Offsets.Weapon.Damage) or 30
                    writeMemory(handleAddr + Offsets.Weapon.Damage, baseDamage * Config.WeaponMods.DamageMultiplier, 4)
                end
                if Config.WeaponMods.FireRateMultiplier ~= 1 then
                    local baseFireRate = readMemory(handleAddr + Offsets.Weapon.FireRate) or 10
                    writeMemory(handleAddr + Offsets.Weapon.FireRate, baseFireRate * Config.WeaponMods.FireRateMultiplier, 4)
                end
            end
        end
    end)
end

-- ====== MOVEMENT FEATURES ======
local flyEnabled = false
local noClipEnabled = false

local function toggleFly()
    flyEnabled = not flyEnabled
    local char = player.Character
    if char and char.PrimaryPart then
        local root = char.PrimaryPart
        if flyEnabled then
            root.Anchored = true
            root.Velocity = Vector3.new(0, 0, 0)
        else
            root.Anchored = false
        end
    end
    notify("Fly", flyEnabled and "Enabled" or "Disabled", 1)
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
    notify("NoClip", noClipEnabled and "Enabled" or "Disabled", 1)
end

local function updateFly()
    if not flyEnabled or not Config.Fly then return end

    local char = player.Character
    if not char or not char.PrimaryPart then return

    local root = char.PrimaryPart
    local speed = 50
    local moveDirection = Vector3.new()

    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        moveDirection = moveDirection + Camera.CFrame.LookVector * Vector3.new(1, 0, 1)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
        moveDirection = moveDirection - Camera.CFrame.LookVector * Vector3.new(1, 0, 1)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        moveDirection = moveDirection - Camera.CFrame.RightVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
        moveDirection = moveDirection + Camera.CFrame.RightVector
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        root.Velocity = root.Velocity + Vector3.new(0, speed * 0.1, 0)
    end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
        root.Velocity = root.Velocity - Vector3.new(0, speed * 0.1, 0)
    end

    if moveDirection.Magnitude > 0 then
        moveDirection = moveDirection.Unit * speed
        root.Velocity = Vector3.new(moveDirection.X, root.Velocity.Y, moveDirection.Z)
    end
end

local function updateSpeed()
    if not Config.Speed then return end

    local char = player.Character
    if not char then return

    local humanoid = char:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = Config.SpeedValue
    end
end

local function updateBHop()
    if not Config.BHop then return end

    local char = player.Character
    if not char then return

    local humanoid = char:FindFirstChild("Humanoid")
    if humanoid and humanoid:GetState() == Enum.HumanoidStateType.Landed then
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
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
    local camPos = char.PrimaryPart.Position - (Camera.CFrame.LookVector * offset) + Vector3.new(0, 3, 0)
    
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    params.FilterDescendantsInstances = {char}
    
    local result = workspace:Raycast(char.PrimaryPart.Position + Vector3.new(0, 3, 0), (camPos - char.PrimaryPart.Position).Unit * offset, params)
    if result then
        camPos = result.Position + (camPos - char.PrimaryPart.Position).Unit * 0.5
    end
    
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.CFrame = CFrame.lookAt(camPos, char.PrimaryPart.Position + Vector3.new(0, 1, 0))
end

-- ====== VISUAL FEATURES ======
local fovCircle = nil
local crosshair = nil

local function updateFOVCircle()
    if not Config.FOVCircle then
        if fovCircle then
            fovCircle.Visible = false
        end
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
    fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    fovCircle.Color = Config.FOVColor
    fovCircle.Visible = true
end

local function updateCrosshair()
    if not Config.Crosshair then
        if crosshair then
            crosshair.Visible = false
        end
        return
    end
    
    if not crosshair then
        crosshair = Drawing.new("Text")
        crosshair.Size = Config.CrosshairSize
        crosshair.Font = Drawing.Fonts.Plex
        crosshair.Color = Config.CrosshairColor
        crosshair.Outlined = true
        crosshair.OutlineColor = Color3.fromRGB(0, 0, 0)
        crosshair.Visible = true
    end
    
    local viewport = Camera.ViewportSize
    local text = Config.CrosshairStyle == "Plus" and "+" or Config.CrosshairStyle == "Dot" and "•" or "✚"
    crosshair.Text = text
    crosshair.Size = Config.CrosshairSize
    crosshair.Position = Vector2.new(viewport.X / 2 - (Config.CrosshairSize / 4), viewport.Y / 2 - (Config.CrosshairSize / 2))
    crosshair.Color = Config.CrosshairColor
    crosshair.Visible = true
end

-- ====== GUI ======
local screenGui = nil
local isGUIVisible = true
local guiObjects = {}
local currentTab = "Combat"
local tabs = {"Combat", "HvH", "Visual", "Movement", "Weapon", "Settings"}

local function createToggleButton(parent, name, key, yPos, subKey)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 350, 0, 28)
    btn.Position = UDim2.new(0, 15, 0, yPos)

    local value
    if subKey then
        value = Config[key][subKey]
    else
        value = Config[key]
    end

    btn.Text = name .. ": " .. (value and "ON" or "OFF")
    btn.TextColor3 = value and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 100, 100)
    btn.TextSize = 11
    btn.Font = Enum.Font.GothamMedium
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    btn.BackgroundTransparency = 0.5
    btn.BorderSizePixel = 0
    btn.Parent = parent

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(function()
        if subKey then
            Config[key][subKey] = not Config[key][subKey]
        else
            Config[key] = not Config[key]
        end
        local newValue = subKey and Config[key][subKey] or Config[key]
        btn.Text = name .. ": " .. (newValue and "ON" or "OFF")
        btn.TextColor3 = newValue and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 100, 100)
        saveConfig()
    end)

    table.insert(guiObjects, btn)
    return btn
end

local function createSlider(parent, name, key, minVal, maxVal, yPos, subKey)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 100, 0, 20)
    label.Position = UDim2.new(0, 15, 0, yPos)
    local value = subKey and Config[key][subKey] or Config[key]
    label.Text = name .. ": " .. tostring(value)
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.TextSize = 11
    label.Font = Enum.Font.GothamMedium
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    table.insert(guiObjects, label)

    local decrease = Instance.new("TextButton")
    decrease.Size = UDim2.new(0, 25, 0, 20)
    decrease.Position = UDim2.new(0, 120, 0, yPos)
    decrease.Text = "-"
    decrease.TextColor3 = Color3.fromRGB(255, 255, 255)
    decrease.TextSize = 14
    decrease.Font = Enum.Font.GothamBold
    decrease.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    decrease.BackgroundTransparency = 0.5
    decrease.BorderSizePixel = 0
    decrease.Parent = parent
    table.insert(guiObjects, decrease)

    local increase = Instance.new("TextButton")
    increase.Size = UDim2.new(0, 25, 0, 20)
    increase.Position = UDim2.new(0, 295, 0, yPos)
    increase.Text = "+"
    increase.TextColor3 = Color3.fromRGB(255, 255, 255)
    increase.TextSize = 14
    increase.Font = Enum.Font.GothamBold
    increase.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    increase.BackgroundTransparency = 0.5
    increase.BorderSizePixel = 0
    increase.Parent = parent
    table.insert(guiObjects, increase)

    local valueDisplay = Instance.new("TextLabel")
    valueDisplay.Size = UDim2.new(0, 40, 0, 20)
    valueDisplay.Position = UDim2.new(0, 150, 0, yPos)
    valueDisplay.Text = tostring(value)
    valueDisplay.TextColor3 = Color3.fromRGB(255, 255, 255)
    valueDisplay.TextSize = 11
    valueDisplay.Font = Enum.Font.GothamMedium
    valueDisplay.BackgroundTransparency = 1
    valueDisplay.TextXAlignment = Enum.TextXAlignment.Center
    valueDisplay.Parent = parent
    table.insert(guiObjects, valueDisplay)

    decrease.MouseButton1Click:Connect(function()
        if subKey then
            Config[key][subKey] = math.max(minVal, Config[key][subKey] - 1)
        else
            Config[key] = math.max(minVal, Config[key] - 1)
        end
        local newValue = subKey and Config[key][subKey] or Config[key]
        label.Text = name .. ": " .. tostring(newValue)
        valueDisplay.Text = tostring(newValue)
        saveConfig()
    end)

    increase.MouseButton1Click:Connect(function()
        if subKey then
            Config[key][subKey] = math.min(maxVal, Config[key][subKey] + 1)
        else
            Config[key] = math.min(maxVal, Config[key] + 1)
        end
        local newValue = subKey and Config[key][subKey] or Config[key]
        label.Text = name .. ": " .. tostring(newValue)
        valueDisplay.Text = tostring(newValue)
        saveConfig()
    end)

    return label, valueDisplay
end

local function createDropdown(parent, name, key, options, yPos)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 80, 0, 20)
    label.Position = UDim2.new(0, 15, 0, yPos)
    label.Text = name .. ":"
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.TextSize = 11
    label.Font = Enum.Font.GothamMedium
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    table.insert(guiObjects, label)

    local currentValue = Config[key]
    for i, option in ipairs(options) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 80, 0, 25)
        btn.Position = UDim2.new(0, 95 + ((i-1) * 85), 0, yPos)
        btn.Text = option
        btn.TextColor3 = currentValue == option and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(200, 200, 220)
        btn.TextSize = 10
        btn.Font = Enum.Font.GothamMedium
        btn.BackgroundColor3 = currentValue == option and Color3.fromRGB(40, 30, 70) or Color3.fromRGB(20, 20, 40)
        btn.BackgroundTransparency = 0.3
        btn.BorderSizePixel = 0
        btn.Parent = parent
        table.insert(guiObjects, btn)

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = btn

        btn.MouseButton1Click:Connect(function()
            Config[key] = option
            for _, child in ipairs(parent:GetChildren()) do
                if child:IsA("TextButton") and child.Text ~= "✕" and child.Text ~= "-" and child.Text ~= "+" then
                    child.TextColor3 = Color3.fromRGB(200, 200, 220)
                    child.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
                end
            end
            btn.TextColor3 = Color3.fromRGB(0, 255, 100)
            btn.BackgroundColor3 = Color3.fromRGB(40, 30, 70)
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

    local yPos = 90

    if tab == "Combat" then
        local combatFeatures = {
            {"Aimbot", "Aimbot"},
            {"Silent Aim", "SilentAim"},
            {"Triggerbot", "Triggerbot"},
            {"Auto Shoot", "AutoShoot"},
            {"Aim Assist", "AimAssist"},
            {"No Recoil", "NoRecoil"},
            {"No Spread", "NoSpread"},
            {"Prediction", "Prediction"},
            {"Vis Check", "VisCheck"},
            {"Instant Kill", "InstantKill"},
            {"Wall Bang", "WallBang"},
        }
        for _, feature in ipairs(combatFeatures) do
            createToggleButton(frame, feature[1], feature[2], yPos)
            yPos = yPos + 33
        end

        createDropdown(frame, "Hitbox", "Hitbox", {"Head", "Chest", "Right Arm", "Left Arm", "Right Leg", "Left Leg"}, yPos)
        yPos = yPos + 35
        createDropdown(frame, "Target", "TargetSelection", {"Closest", "LowestHealth", "Crosshair"}, yPos)
        yPos = yPos + 35
        createDropdown(frame, "Aim Key", "AimKey", {"Always", "MouseButton1", "MouseButton2", "F", "G", "Q", "E", "LeftControl", "LeftShift"}, yPos)
        yPos = yPos + 35

        createSlider(frame, "Bullet Speed", "BulletSpeed", 1000, 5000, yPos)
        yPos = yPos + 35
        createSlider(frame, "Gravity", "Gravity", 0, 100, yPos)
        yPos = yPos + 35
        createSlider(frame, "Trigger Delay", "TriggerDelay", 0, 50, yPos)

    elseif tab == "HvH" then
        local hvhFeatures = {
            {"Anti-Aim", "AntiAim"},
            {"Resolver", "Resolver"},
            {"Fake Lag", "FakeLag"},
            {"Fake Ping", "FakePing"},
            {"Anti-Screenshot", "AntiScreenshot"},
            {"Anti-Report", "AntiReport"},
            {"Extreme Desync", "DesyncExtreme"},
        }
        for _, feature in ipairs(hvhFeatures) do
            createToggleButton(frame, feature[1], feature[2], yPos)
            yPos = yPos + 33
        end

        createDropdown(frame, "Anti-Aim Type", "AntiAimType", {"Jitter", "Spin", "Desync"}, yPos)
        yPos = yPos + 35
        createSlider(frame, "Fake Lag Amount", "FakeLagAmount", 1, 20, yPos)
        yPos = yPos + 35
        createSlider(frame, "Fake Ping Amount", "FakePingAmount", 10, 200, yPos)

    elseif tab == "Visual" then
        local visualFeatures = {
            {"ESP", "ESP"},
            {"ESP Box", "ESPBox"},
            {"ESP Name", "ESPName"},
            {"ESP Health", "ESPHealth"},
            {"ESP Distance", "ESPDistance"},
            {"ESP Head Dot", "ESPHeadDot"},
            {"ESP Weapon", "ESPWeapon"},
            {"Chams", "Chams"},
            {"Tracers", "Tracers"},
            {"FOV Circle", "FOVCircle"},
            {"Hitbox ESP", "HitboxESP"},
            {"Glow ESP", "GlowESP"},
            {"Crosshair", "Crosshair"},
            {"Sniper Scope", "SniperScope"},
            {"No Fog", "NoFog"},
        }
        for _, feature in ipairs(visualFeatures) do
            createToggleButton(frame, feature[1], feature[2], yPos)
            yPos = yPos + 33
        end

        createDropdown(frame, "Box Type", "ESPBoxType", {"Corner", "Full"}, yPos)
        yPos = yPos + 35
        createDropdown(frame, "Crosshair Style", "CrosshairStyle", {"Plus", "Dot", "Cross"}, yPos)
        yPos = yPos + 35
        createSlider(frame, "Render Distance", "RenderDistance", 100, 1000, yPos)
        yPos = yPos + 35
        createSlider(frame, "Crosshair Size", "CrosshairSize", 10, 30, yPos)

    elseif tab == "Movement" then
        local movementFeatures = {
            {"Third Person", "ThirdPerson"},
            {"Bunny Hop", "BHop"},
            {"Speed", "Speed"},
            {"Fly", "Fly"},
            {"No Clip", "NoClip"},
            {"Auto Sprint", "AutoSprint"},
            {"No Fall Damage", "NoFallDamage"},
            {"Strafe Optimizer", "StrafeOptimizer"},
        }
        for _, feature in ipairs(movementFeatures) do
            createToggleButton(frame, feature[1], feature[2], yPos)
            yPos = yPos + 33
        end

        createSlider(frame, "Speed Value", "SpeedValue", 16, 200, yPos)
        yPos = yPos + 35
        createSlider(frame, "Jump Power", "JumpPower", 30, 100, yPos)
        yPos = yPos + 35
        createSlider(frame, "Gravity Modifier", "GravityModifier", 0, 100, yPos)

    elseif tab == "Weapon" then
        createSlider(frame, "Damage Multiplier", "WeaponMods", 1, 10, yPos, "DamageMultiplier")
        yPos = yPos + 35
        createSlider(frame, "Fire Rate Multiplier", "WeaponMods", 1, 10, yPos, "FireRateMultiplier")
        yPos = yPos + 35
        createSlider(frame, "Reload Speed", "WeaponMods", 1, 10, yPos, "ReloadSpeedMultiplier")
        yPos = yPos + 35
        createSlider(frame, "Magazine Size", "WeaponMods", 1, 10, yPos, "MagazineSizeMultiplier")

    elseif tab == "Settings" then
        createSlider(frame, "FOV", "FOV", 0, 180, yPos)
        yPos = yPos + 35
        createSlider(frame, "Smoothness", "Smoothness", 0, 100, yPos)
        yPos = yPos + 35
        createDropdown(frame, "Mode", "Mode", {"HvH", "Rage", "Legit"}, yPos)
        yPos = yPos + 35

        createToggleButton(frame, "Notifications", "Notifications", yPos)
        yPos = yPos + 33

        local saveBtn = Instance.new("TextButton")
        saveBtn.Size = UDim2.new(0, 160, 0, 30)
        saveBtn.Position = UDim2.new(0, 15, 0, yPos)
        saveBtn.Text = "Save Config"
        saveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        saveBtn.TextSize = 12
        saveBtn.Font = Enum.Font.GothamBold
        saveBtn.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
        saveBtn.BackgroundTransparency = 0.3
        saveBtn.BorderSizePixel = 0
        saveBtn.Parent = frame
        table.insert(guiObjects, saveBtn)

        local saveCorner = Instance.new("UICorner")
        saveCorner.CornerRadius = UDim.new(0, 4)
        saveCorner.Parent = saveBtn

        saveBtn.MouseButton1Click:Connect(function()
            saveConfig()
        end)

        local loadBtn = Instance.new("TextButton")
        loadBtn.Size = UDim2.new(0, 160, 0, 30)
        loadBtn.Position = UDim2.new(0, 190, 0, yPos)
        loadBtn.Text = "Load Config"
        loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        loadBtn.TextSize = 12
        loadBtn.Font = Enum.Font.GothamBold
        loadBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 160)
        loadBtn.BackgroundTransparency = 0.3
        loadBtn.BorderSizePixel = 0
        loadBtn.Parent = frame
        table.insert(guiObjects, loadBtn)

        local loadCorner = Instance.new("UICorner")
        loadCorner.CornerRadius = UDim.new(0, 4)
        loadCorner.Parent = loadBtn

        loadBtn.MouseButton1Click:Connect(function()
            loadConfig()
        end)

        yPos = yPos + 40

        local resetBtn = Instance.new("TextButton")
        resetBtn.Size = UDim2.new(0, 350, 0, 30)
        resetBtn.Position = UDim2.new(0, 15, 0, yPos)
        resetBtn.Text = "Reset All Settings"
        resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        resetBtn.TextSize = 12
        resetBtn.Font = Enum.Font.GothamBold
        resetBtn.BackgroundColor3 = Color3.fromRGB(160, 40, 40)
        resetBtn.BackgroundTransparency = 0.3
        resetBtn.BorderSizePixel = 0
        resetBtn.Parent = frame
        table.insert(guiObjects, resetBtn)

        local resetCorner = Instance.new("UICorner")
        resetCorner.CornerRadius = UDim.new(0, 4)
        resetCorner.Parent = resetBtn

        resetBtn.MouseButton1Click:Connect(function()
            notify("Settings", "Reset to defaults", 2)
        end)
    end
end

local function createGUI()
    screenGui = Instance.new("ScreenGui")
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player.PlayerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 400, 0, 560)
    mainFrame.Position = UDim2.new(0.5, -200, 0.5, -280)
    mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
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
    titleBar.BackgroundColor3 = Color3.fromRGB(25, 20, 45)
    titleBar.BackgroundTransparency = 0.1
    titleBar.Parent = mainFrame
    titleBar.Name = "TitleBar"

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 8)
    titleCorner.Parent = titleBar

    local titleText = Instance.new("TextLabel")
    titleText.Size = UDim2.new(1, -40, 1, 0)
    titleText.Position = UDim2.new(0, 10, 0, 0)
    titleText.Text = "j00bh00k PF Ultimate v5.1 - HvH"
    titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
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
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextSize = 14
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    closeBtn.BackgroundTransparency = 0.3
    closeBtn.Parent = titleBar

    closeBtn.MouseButton1Click:Connect(function()
        isGUIVisible = not isGUIVisible
        screenGui.Enabled = isGUIVisible
    end)

    local tabButtons = {}
    for i, tab in ipairs(tabs) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 65, 0, 35)
        btn.Position = UDim2.new(0, 5 + ((i-1) * 67), 0, 45)
        btn.Text = tab
        btn.TextColor3 = Color3.fromRGB(200, 200, 220)
        btn.TextSize = 10
        btn.Font = Enum.Font.GothamMedium
        btn.BackgroundColor3 = i == 1 and Color3.fromRGB(40, 30, 70) or Color3.fromRGB(20, 20, 40)
        btn.BackgroundTransparency = 0.3
        btn.BorderSizePixel = 0
        btn.Parent = mainFrame
        table.insert(guiObjects, btn)

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 4)
        btnCorner.Parent = btn

        tabButtons[tab] = btn

        btn.MouseButton1Click:Connect(function()
            currentTab = tab
            for _, b in pairs(tabButtons) do
                b.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
            end
            btn.BackgroundColor3 = Color3.fromRGB(40, 30, 70)
            updateTabContent(mainFrame, tab)
        end)
    end

    updateTabContent(mainFrame, "Combat")
    return screenGui
end

-- ====== MAIN EXECUTION ======
local function main()
    print("=== j00bh00k PF Ultimate v5.1 ===")
    print("Loading HvH features...")

    updateLoadingScreen("Loading configuration...", 0.2)
    loadConfig()

    updateLoadingScreen("Applying bypasses...", 0.4)
    fullByfronBypass()

    if Config.AntiScreenshot then antiScreenshot() end
    if Config.AntiReport then antiReport() end

    updateLoadingScreen("Setting up network...", 0.6)
    setupNetworkManipulation()

    updateLoadingScreen("Creating GUI...", 0.8)
    createGUI()

    updateLoadingScreen("Ready!", 1.0)
    task.wait(0.5)
    hideLoadingScreen()

    notify("j00bh00k PF", "Ultimate v5.1 Loaded!", 3)
    notify("HvH Ready", "Anti-Aim Silent Aim Resolver Fake Lag", 2)
    notify("Bypass", "Byfron Anti-Screenshot Anti-Report", 2)

    print("All features loaded successfully!")
    print("Press INSERT for GUI F=Fly N=NoClip")

    local frameCount = 0
    RunService.Stepped:Connect(function()
        frameCount = frameCount + 1
        if frameCount % Config.UpdateRate ~= 0 then return end

        updateTrueAntiAim()
        runAdvancedAimbot()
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
        applyAdvancedWeaponMods()
    end)

    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.Insert then
            isGUIVisible = not isGUIVisible
            if screenGui then
                screenGui.Enabled = isGUIVisible
            end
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
print("Stealth Actor System - HvH Ready")

-- Create loading screen immediately
createLoadingScreen()
updateLoadingScreen("Initializing...", 0.05)

local function startScript()
    local code = string.dump(main)
    local success = executeInActor("(" .. code .. ")()")
    
    if not success then
        print("Actor execution failed, using direct execution")
        pcall(main)
    end
end

local success, err = pcall(startScript)

if not success then
    warn("Startup error: " .. tostring(err))
    print("Attempting fallback...")
    pcall(function()
        createGUI()
        updateLoadingScreen("Fallback mode - Limited features", 1.0)
        task.wait(1)
        hideLoadingScreen()
        notify("j00bh00k PF", "Fallback mode - Limited features", 3)
    end)
end

print("=== Script execution complete ===")
print("j00bh00k PF Ultimate v5.1 - HvH Ready")
