--[[
    🔥 FOUNDER SCRIPTS 🔥
    🎮 Escape Tsunami For Brainrots MOBILE HUB
    📱 Оптимизировано для телефона
    💎 Auto Farm Brainrots | Auto Collect | ESP | Teleport | Speed
    ⚡ Loadstring by Founder Scripts (2024)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Anti-AFK
local vu = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    vu:CaptureController()
    vu:ClickButton2(Vector2.new())
end)

-- Главное GUI (Mobile Friendly)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseBtn = Instance.new("TextButton")
local TabFrame = Instance.new("Frame")
local TabScroll = Instance.new("ScrollingFrame")
local FarmTab = Instance.new("TextButton")
local CollectTab = Instance.new("TextButton")
local PlayerTab = Instance.new("TextButton")
local VisualTab = Instance.new("TextButton")
local ContentFrame = Instance.new("Frame")
local FarmContent = Instance.new("ScrollingFrame")
local CollectContent = Instance.new("ScrollingFrame")
local PlayerContent = Instance.new("ScrollingFrame")
local VisualContent = Instance.new("ScrollingFrame")

-- Переменные
local Farming = false
local AutoCollect = false
local ESPEnabled = false
local SpeedEnabled = false
local JumpPowerEnabled = false
local InfiniteYieldEnabled = false
local brainrotList = {}
local espConnections = {}

-- UI Setup
ScreenGui.Name = "FounderScriptsHub"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.Size = UDim2.new(0, 350, 0, 450)
MainFrame.Active = true
MainFrame.Draggable = true

-- Закругленные углы
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = MainFrame

Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 10, 0, 5)
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 FOUNDER SCRIPTS 🔥\nEscape Tsunami Brainrots HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left

CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -45, 0, 10)
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = CloseBtn

TabFrame.Name = "TabFrame"
TabFrame.Parent = MainFrame
TabFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TabFrame.BorderSizePixel = 0
TabFrame.Position = UDim2.new(0, 0, 0, 50)
TabFrame.Size = UDim2.new(1, 0, 0, 50)

TabScroll.Name = "TabScroll"
TabScroll.Parent = TabFrame
TabScroll.BackgroundTransparency = 1
TabScroll.BorderSizePixel = 0
TabScroll.Position = UDim2.new(0, 0, 0, 0)
TabScroll.Size = UDim2.new(1, 0, 1, 0)
TabScroll.ScrollBarThickness = 0

-- Табы
local tabs = {"Farm", "Collect", "Player", "Visual"}
for i, tabName in ipairs(tabs) do
    local tabBtn = Instance.new("TextButton")
    tabBtn.Name = tabName .. "Tab"
    tabBtn.Parent = TabScroll
    tabBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    tabBtn.BorderSizePixel = 0
    tabBtn.Position = UDim2.new(0, (i-1)*87.5, 0, 0)
    tabBtn.Size = UDim2.new(0, 87.5, 1, 0)
    tabBtn.Font = Enum.Font.GothamSemibold
    tabBtn.Text = tabName
    tabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    tabBtn.TextScaled = true
    local tabCorner = Instance.new("UICorner")
    tabCorner.CornerRadius = UDim.new(0, 8)
    tabCorner.Parent = tabBtn
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, child in pairs(TabScroll:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
                child.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
        end
        tabBtn.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
        tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        
        -- Показать контент
        for _, content in pairs(ContentFrame:GetChildren()) do
            content.Visible = false
        end
        _G[tabName .. "Content"].Visible = true
    end)
end

ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 100)
ContentFrame.Size = UDim2.new(1, 0, 1, -100)

-- FARM TAB
FarmContent.Name = "FarmContent"
FarmContent.Parent = ContentFrame
FarmContent.BackgroundTransparency = 1
FarmContent.BorderSizePixel = 0
FarmContent.Position = UDim2.new(0, 10, 0, 0)
FarmContent.Size = UDim2.new(1, -20, 1, 0)
FarmContent.ScrollBarThickness = 4
FarmContent.CanvasSize = UDim2.new(0, 0, 0, 400)

local autoFarmBtn = Instance.new("TextButton")
autoFarmBtn.Name = "AutoFarm"
autoFarmBtn.Parent = FarmContent
autoFarmBtn.BackgroundColor3 = Color3.fromRGB(0, 162, 0)
autoFarmBtn.BorderSizePixel = 0
autoFarmBtn.Position = UDim2.new(0, 10, 0, 10)
autoFarmBtn.Size = UDim2.new(1, -20, 0, 50)
autoFarmBtn.Font = Enum.Font.GothamBold
autoFarmBtn.Text = "🚀 AUTO FARM BRAINROTS: OFF"
autoFarmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
autoFarmBtn.TextScaled = true
local farmCorner = Instance.new("UICorner")
farmCorner.CornerRadius = UDim.new(0, 8)
farmCorner.Parent = autoFarmBtn

-- COLLECT TAB
CollectContent.Name = "CollectContent"
CollectContent.Parent = ContentFrame
CollectContent.BackgroundTransparency = 1
CollectContent.Visible = false
CollectContent.Size = UDim2.new(1, -20, 1, 0)
CollectContent.ScrollBarThickness = 4
CollectContent.CanvasSize = UDim2.new(0, 0, 0, 300)

local autoCollectBtn = Instance.new("TextButton")
autoCollectBtn.Name = "AutoCollect"
autoCollectBtn.Parent = CollectContent
autoCollectBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
autoCollectBtn.BorderSizePixel = 0
autoCollectBtn.Position = UDim2.new(0, 10, 0, 10)
autoCollectBtn.Size = UDim2.new(1, -20, 0, 50)
autoCollectBtn.Font = Enum.Font.GothamBold
autoCollectBtn.Text = "💰 AUTO COLLECT: OFF"
autoCollectBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
autoCollectBtn.TextScaled = true
local collectCorner = Instance.new("UICorner")
collectCorner.CornerRadius = UDim.new(0, 8)
collectCorner.Parent = autoCollectBtn

-- PLAYER TAB
PlayerContent.Name = "PlayerContent"
PlayerContent.Parent = ContentFrame
PlayerContent.BackgroundTransparency = 1
PlayerContent.Visible = false
PlayerContent.Size = UDim2.new(1, -20, 1, 0)
PlayerContent.ScrollBarThickness = 4
PlayerContent.CanvasSize = UDim2.new(0, 0, 0, 500)

local speedBtn = Instance.new("TextButton")
speedBtn.Name = "SpeedHack"
speedBtn.Parent = PlayerContent
speedBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 128)
speedBtn.BorderSizePixel = 0
speedBtn.Position = UDim2.new(0, 10, 0, 10)
speedBtn.Size = UDim2.new(1, -20, 0, 50)
speedBtn.Font = Enum.Font.GothamBold
speedBtn.Text = "⚡ SPEED HACK: OFF (16)"
speedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
speedBtn.TextScaled = true
local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 8)
speedCorner.Parent = speedBtn

local jumpBtn = Instance.new("TextButton")
jumpBtn.Name = "JumpPower"
jumpBtn.Parent = PlayerContent
jumpBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
jumpBtn.BorderSizePixel = 0
jumpBtn.Position = UDim2.new(0, 10, 0, 70)
jumpBtn.Size = UDim2.new(1, -20, 0, 50)
jumpBtn.Font = Enum.Font.GothamBold
jumpBtn.Text = "🦘 JUMP POWER: OFF (50)"
jumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpBtn.TextScaled = true
local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0, 8)
jumpCorner.Parent = jumpBtn

local infYieldBtn = Instance.new("TextButton")
infYieldBtn.Name = "InfiniteYield"
infYieldBtn.Parent = PlayerContent
infYieldBtn.BackgroundColor3 = Color3.fromRGB(128, 0, 255)
infYieldBtn.BorderSizePixel = 0
infYieldBtn.Position = UDim2.new(0, 10, 0, 130)
infYieldBtn.Size = UDim2.new(1, -20, 0, 50)
infYieldBtn.Font = Enum.Font.GothamBold
infYieldBtn.Text = "✨ INFINITE YIELD: OFF"
infYieldBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
infYieldBtn.TextScaled = true
local iyCorner = Instance.new("UICorner")
iyCorner.CornerRadius = UDim.new(0, 8)
iyCorner.Parent = infYieldBtn

-- VISUAL TAB
VisualContent.Name = "VisualContent"
VisualContent.Parent = ContentFrame
VisualContent.BackgroundTransparency = 1
VisualContent.Visible = false
VisualContent.Size = UDim2.new(1, -20, 1, 0)
VisualContent.ScrollBarThickness = 4

local espBtn = Instance.new("TextButton")
espBtn.Name = "ESP"
espBtn.Parent = VisualContent
espBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
espBtn.BorderSizePixel = 0
espBtn.Position = UDim2.new(0, 10, 0, 10)
espBtn.Size = UDim2.new(1, -20, 0, 50)
espBtn.Font = Enum.Font.GothamBold
espBtn.Text = "👁️ BRAINROT ESP: OFF"
espBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
espBtn.TextScaled = true
local espCorner = Instance.new("UICorner")
espCorner.CornerRadius = UDim.new(0, 8)
espCorner.Parent = espBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ФУНКЦИИ

-- Сканирование Brainrots
local function scanBrainrots()
    brainrotList = {}
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj.Name:lower():find("brainrot") or obj.Name:lower():find("skibidi") or 
           obj.Name:lower():find("ohio") or obj.Name:lower():find("sigma") or
           obj:IsA("Model") and (obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso")) then
            if obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") then
                table.insert(brainrotList, obj)
            end
        end
    end
    -- Дополнительный поиск коллектаблов
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj.Name:lower():find("coin") or obj.Name:lower():find("gem") or obj.Name:lower():find("collect") then
            table.insert(brainrotList, obj)
        end
    end
end

-- Auto Farm
spawn(function()
    while true do
        if Farming then
            scanBrainrots()
            for _, brainrot in pairs(brainrotList) do
                if brainrot and brainrot.Parent then
                    local hrp = brainrot:FindFirstChild("HumanoidRootPart") or brainrot:FindFirstChild("Torso") or brainrot.PrimaryPart
                    if hrp and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local distance = (hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                        if distance < 50 then
                            -- Телепорт к цели
                            LocalPlayer.Character.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0, 5, 0)
                            -- Коллект
                            firetouchinterest(LocalPlayer.Character.HumanoidRootPart, hrp, 0)
                            wait(0.1)
                            firetouchinterest(LocalPlayer.Character.HumanoidRootPart, hrp, 1)
                        end
                    end
                end
            end
        end
        wait(0.1)
    end
end)

-- Auto Collect
spawn(function()
    while true do
        if AutoCollect then
            scanBrainrots()
            for _, item in pairs(brainrotList) do
                if item and item.Parent and item:IsA("BasePart") then
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        firetouchinterest(char.HumanoidRootPart, item, 0)
                        wait(0.1)
                        firetouchinterest(char.HumanoidRootPart, item, 1)
                    end
                end
            end
        end
        wait(0.5)
    end
end)

-- Speed Hack
local speedValue = 16
speedBtn.MouseButton1Click:Connect(function()
    SpeedEnabled = not SpeedEnabled
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = SpeedEnabled and speedValue or 16
        speedBtn.Text = "⚡ SPEED HACK: " .. (SpeedEnabled and "ON ("..speedValue..")" or "OFF (16)")
        speedBtn.BackgroundColor3 = SpeedEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 128)
    end
end)

-- Jump Power
local jumpValue = 50
jumpBtn.MouseButton1Click:Connect(function()
    JumpPowerEnabled = not JumpPowerEnabled
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.JumpPower = JumpPowerEnabled and jumpValue or 50
        jumpBtn.Text = "🦘 JUMP POWER: " .. (JumpPowerEnabled and "ON ("..jumpValue..")" or "OFF (50)")
        jumpBtn.BackgroundColor3 = JumpPowerEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(0, 255, 0)
    end
end)

-- Auto Farm Toggle
autoFarmBtn.MouseButton1Click:Connect(function()
    Farming = not Farming
    autoFarmBtn.Text = "🚀 AUTO FARM BRAINROTS: " .. (Farming and "ON" or "OFF")
    autoFarmBtn.BackgroundColor3 = Farming and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(0, 162, 0)
end)

-- Auto Collect Toggle
autoCollectBtn.MouseButton1Click:Connect(function()
    AutoCollect = not AutoCollect
    autoCollectBtn.Text = "💰 AUTO COLLECT: " .. (AutoCollect and "ON" or "OFF")
    autoCollectBtn.BackgroundColor3 = AutoCollect and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 165, 0)
end)

-- ESP System
espBtn.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled
    if ESPEnabled then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if (obj.Name:lower():find("brainrot") or obj.Name:lower():find("skibidi") or 
                obj.Name:lower():find("coin") or obj.Name:lower():find("gem")) and 
                (obj:IsA("BasePart") or obj:FindFirstChild("HumanoidRootPart")) then
                
                local esp = Instance.new("BillboardGui")
                esp.Name = "ESP"
                esp.Parent = obj
                esp.Size = UDim2.new(0, 100, 0, 50)
                esp.StudsOffset = Vector3.new(0, 3, 0)
                
                local label = Instance.new("TextLabel")
                label.Parent = esp
                label.BackgroundTransparency = 1
                label.Size = UDim2.new(1, 0, 1, 0)
                label.Font = Enum.Font.GothamBold
                label.Text = obj.Name
                label.TextColor3 = Color3.fromRGB(255, 0, 0)
                label.TextScaled = true
                label.TextStrokeTransparency = 0
                
                local highlight = Instance.new("Highlight")
                highlight.Parent = obj
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            end
        end
    else
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:FindFirstChild("ESP") then
                obj.ESP:Destroy()
            end
            if obj:FindFirstChild("Highlight") then
                obj.Highlight:Destroy()
            end
        end
    end
    
    espBtn.Text = "👁️ BRAINROT ESP: " .. (ESPEnabled and "ON" or "OFF")
    espBtn.BackgroundColor3 = ESPEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(0, 255, 255)
end)

-- Infinite Yield (Mini версия)
infYieldBtn.MouseButton1Click:Connect(function()
    InfiniteYieldEnabled = not InfiniteYieldEnabled
    if InfiniteYieldEnabled then
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
        infYieldBtn.Text = "✨ INFINITE YIELD: ON"
        infYieldBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    else
        infYieldBtn.Text = "✨ INFINITE YIELD: OFF"
        infYieldBtn.BackgroundColor3 = Color3.fromRGB(128, 0, 255)
    end
end)

-- Авто-подключение при респавне
LocalPlayer.CharacterAdded:Connect(function()
    wait(1)
    if SpeedEnabled then
        LocalPlayer.Character.Humanoid.WalkSpeed = speedValue
    end
    if JumpPowerEnabled then
        LocalPlayer.Character.Humanoid.JumpPower = jumpValue
    end
end)

-- Mobile Controls
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end)

print("🔥 FOUNDER SCRIPTS LOADED! Нажми INSERT для открытия/закрытия")
