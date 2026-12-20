--[[
    FindFruits.lua  —  Tiro Hub "Find Fruits" (Blox Fruits)
    Deobfuscated từ XHider v1.2 (mods2077/Scripts). Logic giữ nguyên 1:1, chỉ đổi tên biến + chia section.

    Settings (đặt trước khi chạy):
        getgenv().Settings = { Team = "Pirates" | "Marines" }
]]

--==============================================================
-- [0] Load script phụ CauTrom.lua (chạy song song)
--==============================================================
task.spawn(function()
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/mods2077/Scripts/refs/heads/main/CauTrom.lua"))()
    end)
    if not ok then
        warn("[CauTrom] Lỗi khi tải/chạy:", err)
    end
end)

if not game:IsLoaded() then
    game.Loaded:Wait()
end

--==============================================================
-- [1] Token: chạy lại script -> instance cũ tự dừng
--==============================================================
getgenv().ScriptToken = (getgenv().ScriptToken or 0) + 1
local myToken = getgenv().ScriptToken
local function isAlive()
    return getgenv().ScriptToken == myToken
end

--==============================================================
-- [2] Services / config
--==============================================================
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Settings = getgenv().Settings or {}
local TWEEN_SPEED = 160 -- studs/giây

--==============================================================
-- [3] UI "Dynamic Island" (thanh trạng thái trên đỉnh màn hình)
--     trả về setStatus(text, color, islandWidth?, badgeWidth?)
--==============================================================
local function createIsland()
    local guiParent = gethui and gethui() or CoreGui or LocalPlayer:WaitForChild("PlayerGui")
    local old = guiParent:FindFirstChild("TiroHub_DynamicIsland")
    if old then
        old:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "TiroHub_DynamicIsland"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.DisplayOrder = 999999
    screenGui.Parent = guiParent

    local island = Instance.new("Frame")
    island.Name = "Island"
    island.AnchorPoint = Vector2.new(0.5, 0)
    island.Position = UDim2.new(0.5, 0, 0, 10)
    island.Size = UDim2.new(0, 342, 0, 42)
    island.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
    island.BackgroundTransparency = 0.05
    island.BorderSizePixel = 0
    island.ClipsDescendants = true
    island.Parent = screenGui

    local islandCorner = Instance.new("UICorner")
    islandCorner.CornerRadius = UDim.new(1, 0)
    islandCorner.Parent = island

    local islandStroke = Instance.new("UIStroke")
    islandStroke.Color = Color3.fromRGB(0, 255, 150)
    islandStroke.Thickness = 1.25
    islandStroke.Transparency = 0.35
    islandStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    islandStroke.Parent = island

    local islandGradient = Instance.new("UIGradient")
    islandGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 27, 36)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 14, 20)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(9, 9, 12)),
    })
    islandGradient.Rotation = 90
    islandGradient.Parent = island

    local statusDot = Instance.new("Frame")
    statusDot.Name = "StatusDot"
    statusDot.AnchorPoint = Vector2.new(0, 0.5)
    statusDot.Position = UDim2.new(0, 14, 0.5, 0)
    statusDot.Size = UDim2.new(0, 10, 0, 10)
    statusDot.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
    statusDot.BorderSizePixel = 0
    statusDot.Parent = island

    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = statusDot

    local dotStroke = Instance.new("UIStroke")
    dotStroke.Color = Color3.fromRGB(0, 255, 150)
    dotStroke.Thickness = 2
    dotStroke.Transparency = 0.45
    dotStroke.Parent = statusDot

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.AnchorPoint = Vector2.new(0, 0.5)
    title.Position = UDim2.new(0, 30, 0.5, 0)
    title.Size = UDim2.new(0, 152, 0, 20)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.Text = "Tiro Hub Find Fruits"
    title.TextColor3 = Color3.fromRGB(248, 248, 252)
    title.TextSize = 13
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = island

    local timerLabel = Instance.new("TextLabel")
    timerLabel.Name = "Timer"
    timerLabel.AnchorPoint = Vector2.new(0, 0.5)
    timerLabel.Position = UDim2.new(0, 184, 0.5, 0)
    timerLabel.Size = UDim2.new(0, 42, 0, 18)
    timerLabel.BackgroundTransparency = 1
    timerLabel.Font = Enum.Font.GothamMedium
    timerLabel.Text = "00:00"
    timerLabel.TextColor3 = Color3.fromRGB(145, 148, 165)
    timerLabel.TextSize = 11
    timerLabel.TextXAlignment = Enum.TextXAlignment.Right
    timerLabel.Parent = island

    local divider = Instance.new("Frame")
    divider.Name = "Divider"
    divider.AnchorPoint = Vector2.new(0, 0.5)
    divider.Position = UDim2.new(0, 232, 0.5, 0)
    divider.Size = UDim2.new(0, 1, 0, 16)
    divider.BackgroundColor3 = Color3.fromRGB(75, 78, 95)
    divider.BackgroundTransparency = 0.35
    divider.BorderSizePixel = 0
    divider.Parent = island

    local badge = Instance.new("Frame")
    badge.Name = "StatusBadge"
    badge.AnchorPoint = Vector2.new(1, 0.5)
    badge.Position = UDim2.new(1, -9, 0.5, 0)
    badge.Size = UDim2.new(0, 96, 0, 26)
    badge.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
    badge.BackgroundTransparency = 0.84
    badge.BorderSizePixel = 0
    badge.Parent = island

    local badgeCorner = Instance.new("UICorner")
    badgeCorner.CornerRadius = UDim.new(1, 0)
    badgeCorner.Parent = badge

    local badgeStroke = Instance.new("UIStroke")
    badgeStroke.Color = Color3.fromRGB(0, 255, 150)
    badgeStroke.Thickness = 0.9
    badgeStroke.Transparency = 0.55
    badgeStroke.Parent = badge

    local statusText = Instance.new("TextLabel")
    statusText.Name = "StatusText"
    statusText.Size = UDim2.new(1, 0, 1, 0)
    statusText.BackgroundTransparency = 1
    statusText.Font = Enum.Font.GothamSemibold
    statusText.Text = "N/A"
    statusText.TextColor3 = Color3.fromRGB(0, 255, 150)
    statusText.TextSize = 11.5
    statusText.Parent = badge

    local currentText = "N/A"
    local currentColor = Color3.fromRGB(0, 255, 150)
    local islandWidth = 342
    local badgeWidth = 96

    local function applyState(instant)
        if not screenGui or not screenGui.Parent then
            return
        end
        local info = instant and TweenInfo.new(0)
            or TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        badge.AnchorPoint = Vector2.new(1, 0.5)
        badge.Position = UDim2.new(1, -9, 0.5, 0)
        badge.Size = UDim2.new(0, badgeWidth, 0, 26)

        TweenService:Create(island, info, {
            Position = UDim2.new(0.5, 0, 0, 10),
            Size = UDim2.new(0, islandWidth, 0, 42),
        }):Play()
        TweenService:Create(badge, info, { BackgroundColor3 = currentColor }):Play()
        TweenService:Create(badgeStroke, info, { Color = currentColor }):Play()
        TweenService:Create(statusText, info, { TextColor3 = currentColor }):Play()
        TweenService:Create(statusDot, info, { BackgroundColor3 = currentColor }):Play()
        TweenService:Create(dotStroke, info, { Color = currentColor }):Play()
        TweenService:Create(islandStroke, info, { Color = currentColor }):Play()
    end

    -- Hiệu ứng "thở" của chấm trạng thái
    task.spawn(function()
        local pulseInfo = TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
        while isAlive() and screenGui.Parent do
            local grow = TweenService:Create(dotStroke, pulseInfo, { Thickness = 4.5, Transparency = 0.9 })
            grow:Play()
            grow.Completed:Wait()
            if not isAlive() then
                break
            end
            local shrink = TweenService:Create(dotStroke, pulseInfo, { Thickness = 1.5, Transparency = 0.25 })
            shrink:Play()
            shrink.Completed:Wait()
        end
    end)

    -- Đồng hồ đếm thời gian chạy mm:ss
    local startClock = os.clock()
    task.spawn(function()
        while isAlive() and screenGui.Parent do
            local elapsed = math.floor(os.clock() - startClock)
            timerLabel.Text = string.format("%02d:%02d", math.floor(elapsed / 60), elapsed % 60)
            task.wait(1)
        end
    end)

    local function setStatus(text, color, newIslandWidth, newBadgeWidth)
        if not screenGui or not screenGui.Parent then
            return
        end
        currentText = text
        currentColor = color
        if newIslandWidth then
            islandWidth = newIslandWidth
        end
        if newBadgeWidth then
            badgeWidth = newBadgeWidth
        end
        statusText.Text = currentText
        applyState(false)
    end

    return setStatus
end

local setStatus = createIsland()

--==============================================================
-- [4] Giảm lag (chỉ chạy 1 lần / phiên)
--==============================================================
local function optimizeLag()
    if getgenv().LagOptimized then
        return
    end
    getgenv().LagOptimized = true

    pcall(function()
        local render = settings():FindFirstChildOfClass("RenderSettings") or settings().Rendering
        render.QualityLevel = Enum.QualityLevel.Level01
        render.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04
    end)

    local function stripLighting()
        pcall(function()
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 9e9
            Lighting.FogStart = 9e8
            Lighting.Brightness = 0
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
            if Lighting:FindFirstChild("Bloom") then
                Lighting.Bloom.Enabled = false
            end
            for _, child in ipairs(Lighting:GetChildren()) do
                if child:IsA("PostEffect") or child:IsA("Atmosphere") or child:IsA("Sky") then
                    child:Destroy()
                end
            end
        end)
    end
    stripLighting()

    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            terrain.Decoration = false
            terrain.WaterWaveSize = 0
            terrain.WaterWaveSpeed = 0
            terrain.WaterReflectance = 0
            terrain.WaterTransparency = 1
        end
    end)

    local EFFECT_CLASSES = {
        ParticleEmitter = true,
        Trail = true,
        Beam = true,
        Fire = true,
        Smoke = true,
        Sparkles = true,
        PointLight = true,
        SpotLight = true,
        SurfaceLight = true,
    }

    local function simplify(obj)
        if not obj or not obj.Parent then
            return
        end
        if obj:IsA("BasePart") then
            if obj.Material ~= Enum.Material.Plastic then
                obj.Material = Enum.Material.Plastic
            end
            obj.Reflectance = 0
            obj.CastShadow = false
            if obj:IsA("MeshPart") then
                obj.TextureID = ""
            end
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            obj:Destroy()
        elseif EFFECT_CLASSES[obj.ClassName] then
            obj.Enabled = false
        elseif obj:IsA("Explosion") then
            obj.BlastPressure = 0
            obj.Visible = false
        end
    end

    -- Quét toàn map, cứ 800 object nghỉ 1 frame
    task.spawn(function()
        local descendants = workspace:GetDescendants()
        local BATCH = 800
        for i = 1, #descendants do
            if not isAlive() then
                return
            end
            simplify(descendants[i])
            if i % BATCH == 0 then
                RunService.Heartbeat:Wait()
            end
        end
    end)

    workspace.DescendantAdded:Connect(function(obj)
        if not isAlive() then
            return
        end
        if obj:IsA("BasePart") or obj:IsA("Decal") or obj:IsA("Texture")
            or EFFECT_CLASSES[obj.ClassName] or obj:IsA("Explosion") then
            simplify(obj)
        end
    end)
end
optimizeLag()

--==============================================================
-- [5] Tự chọn team (Settings.Team, mặc định Pirates)
--==============================================================
local function autoSelectTeam()
    local wanted = tostring(Settings.Team or "Pirates"):lower()
    local teamName = (wanted == "marines" or wanted == "marine") and "Marines" or "Pirates"

    task.spawn(function()
        local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:WaitForChild("Remotes", 15)
        local commF = remotes and (remotes:FindFirstChild("CommF_") or remotes:WaitForChild("CommF_", 15))
        if not commF then
            return
        end
        for _ = 1, 10 do
            if not isAlive() then
                return
            end
            if LocalPlayer.Team and LocalPlayer.Team.Name == teamName then
                return
            end
            pcall(function()
                commF:InvokeServer("SetTeam", teamName)
            end)
            task.wait(1)
        end
    end)
end
autoSelectTeam()

--==============================================================
-- [6] Di chuyển: Tween HRP + BodyVelocity giữ người lơ lửng
--==============================================================
local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")
local currentTween = nil
local floatVelocity = nil

local function setFloat(enabled)
    if not rootPart or not rootPart.Parent then
        return
    end
    if enabled then
        if not floatVelocity or not floatVelocity.Parent then
            floatVelocity = Instance.new("BodyVelocity")
            floatVelocity.Name = "TiroTweenVelocity"
            floatVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            floatVelocity.Velocity = Vector3.zero
            floatVelocity.Parent = rootPart
        end
        rootPart.AssemblyLinearVelocity = Vector3.zero
        rootPart.AssemblyAngularVelocity = Vector3.zero
    elseif floatVelocity then
        floatVelocity:Destroy()
        floatVelocity = nil
    end
end

local function stopTween()
    if currentTween then
        currentTween:Cancel()
        currentTween = nil
    end
    setFloat(false)
end

local function tweenTo(targetCFrame)
    if not character or not character.Parent or not rootPart or not rootPart.Parent then
        return
    end
    local distance = (rootPart.Position - targetCFrame.Position).Magnitude
    if distance < 5 then
        stopTween()
        rootPart.CFrame = targetCFrame
        return
    end
    setFloat(true)
    local info = TweenInfo.new(distance / TWEEN_SPEED, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    if currentTween then
        currentTween:Cancel()
    end
    currentTween = TweenService:Create(rootPart, info, { CFrame = targetCFrame })
    currentTween:Play()
    return currentTween
end

local function onCharacterAdded(newCharacter)
    stopTween()
    character = newCharacter
    rootPart = newCharacter:WaitForChild("HumanoidRootPart")
end
LocalPlayer.CharacterAdded:Connect(onCharacterAdded)

-- Noclip
task.spawn(function()
    while isAlive() do
        if character and character.Parent then
            for _, part in ipairs(character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
        task.wait(0.6)
    end
end)

--==============================================================
-- [7] Tìm trái rơi trên map
--==============================================================
local function findFruit()
    for _, obj in ipairs(workspace:GetChildren()) do
        if (obj:IsA("Tool") or obj:IsA("Model")) and obj.Name:find("Fruit", 1, true) then
            local handle = obj:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                return obj
            end
        end
    end
    return nil
end

--==============================================================
-- [8] Tự cất trái vào kho (StoreFruit)
--==============================================================
local function storeFruit(tool)
    if not tool or not tool:IsA("Tool") then
        return
    end
    local eatRemote = tool:FindFirstChild("EatRemote", true)
    if not eatRemote or not eatRemote.Parent then
        return
    end
    local originalName = eatRemote.Parent:GetAttribute("OriginalName")
    if not originalName then
        return
    end
    pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", originalName, tool)
    end)
end

local function storeAllFruits()
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            storeFruit(item)
        end
    end
    if character and character.Parent then
        for _, item in ipairs(character:GetChildren()) do
            storeFruit(item)
        end
    end
end

local function watchContainer(container)
    if not container then
        return
    end
    container.ChildAdded:Connect(function(child)
        if isAlive() and child:IsA("Tool") then
            task.wait(0.1)
            storeFruit(child)
        end
    end)
end

watchContainer(LocalPlayer:FindFirstChild("Backpack"))
watchContainer(character)
LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    watchContainer(LocalPlayer:FindFirstChild("Backpack"))
    watchContainer(newCharacter)
end)

task.spawn(function()
    while isAlive() do
        storeAllFruits()
        task.wait(1)
    end
end)

--==============================================================
-- [9] Server hop (Roblox API + __ServerBrowser của game)
--==============================================================
local function serverHop()
    stopTween()
    setStatus("Hopping", Color3.fromRGB(255, 175, 45), 332, 86)

    local ok, result = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(
            "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
        ))
    end)
    if not ok or not result or not result.data then
        return
    end

    local candidates = {}
    for _, server in ipairs(result.data) do
        if server.id ~= game.JobId and server.playing > 0 and server.playing < server.maxPlayers then
            table.insert(candidates, server)
        end
    end

    local attempts = 0
    while #candidates > 0 and attempts < 10 and isAlive() do
        attempts += 1
        local index = math.random(1, #candidates)
        local server = candidates[index]
        local sent = pcall(function()
            ReplicatedStorage.__ServerBrowser:InvokeServer("teleport", server.id)
        end)
        if sent then
            return
        end
        table.remove(candidates, index)
        task.wait(0.3)
    end
end

--==============================================================
-- [10] Main loop: có trái -> bay tới nhặt, không có -> hop
--==============================================================
while isAlive() do
    local fruit = findFruit()
    if fruit and fruit:FindFirstChild("Handle") then
        setStatus("Collect Fruit", Color3.fromRGB(0, 255, 145), 354, 108)
        local handle = fruit.Handle
        local lastTarget = nil

        while isAlive() and fruit.Parent and handle.Parent do
            if rootPart and rootPart.Parent then
                local target = handle.CFrame + Vector3.new(0, 2, 0)
                local distance = (rootPart.Position - target.Position).Magnitude
                if distance <= 5 then
                    stopTween()
                    rootPart.CFrame = target
                elseif not lastTarget or (lastTarget - target.Position).Magnitude > 3 or not currentTween then
                    -- trái di chuyển > 3 stud hoặc chưa tween -> tween lại
                    lastTarget = target.Position
                    tweenTo(target)
                end
            end
            RunService.Heartbeat:Wait()
        end
        stopTween()
    else
        stopTween()
        task.wait(2)
        if not isAlive() then
            break
        end
        serverHop()
        task.wait(4)
    end
end
