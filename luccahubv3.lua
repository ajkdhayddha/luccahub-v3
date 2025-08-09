-- LuccaHub - Float, Anti Ragdoll, Anti Hit, Invisível, Drag, Minimizar e Fechar (local script)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UIS = game:GetService("UserInputService")

local savedBasePosition = nil
local floatActive = false
local floatConnection = nil

-- Criação da GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LuccaHubFloatUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 250, 0, 250)
Frame.Position = UDim2.new(0.5, -125, 0.5, -125)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = false -- Usaremos drag customizado
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

-- Barra de título para arrastar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Frame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -60, 1, 0)
TitleLabel.Position = UDim2.new(0, 8, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "LuccaHub"
TitleLabel.TextColor3 = Color3.new(1, 1, 1)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextSize = 22
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- Botão Minimizar
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -58, 0, 3)
MinBtn.BackgroundColor3 = Color3.fromRGB(255, 216, 28)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(80, 80, 80)
MinBtn.Font = Enum.Font.SourceSansBold
MinBtn.TextSize = 24
MinBtn.Parent = TitleBar

-- Botão Fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -30, 0, 3)
CloseBtn.BackgroundColor3 = Color3.fromRGB(232, 64, 64)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 18
CloseBtn.Parent = TitleBar

-- Conteúdo principal do hub
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, 0, 1, -32)
ContentFrame.Position = UDim2.new(0, 0, 0, 32)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = Frame

-- Botão "Set Base Position"
local SetBaseBtn = Instance.new("TextButton")
SetBaseBtn.Size = UDim2.new(1, -20, 0, 38)
SetBaseBtn.Position = UDim2.new(0, 10, 0, 10)
SetBaseBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
SetBaseBtn.TextColor3 = Color3.new(1, 1, 1)
SetBaseBtn.Font = Enum.Font.SourceSansBold
SetBaseBtn.TextSize = 20
SetBaseBtn.Text = "Set Base Position"
SetBaseBtn.Parent = ContentFrame

-- Botão "Float to Base"
local FloatBtn = Instance.new("TextButton")
FloatBtn.Size = UDim2.new(1, -20, 0, 38)
FloatBtn.Position = UDim2.new(0, 10, 0, 58)
FloatBtn.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
FloatBtn.TextColor3 = Color3.new(1, 1, 1)
FloatBtn.Font = Enum.Font.SourceSansBold
FloatBtn.TextSize = 20
FloatBtn.Text = "Float to Base"
FloatBtn.Parent = ContentFrame

-- Botão Invisível
local InvisBtn = Instance.new("TextButton")
InvisBtn.Size = UDim2.new(1, -20, 0, 38)
InvisBtn.Position = UDim2.new(0, 10, 0, 106)
InvisBtn.BackgroundColor3 = Color3.fromRGB(130, 70, 180)
InvisBtn.TextColor3 = Color3.new(1, 1, 1)
InvisBtn.Font = Enum.Font.SourceSansBold
InvisBtn.TextSize = 20
InvisBtn.Text = "Invisível"
InvisBtn.Parent = ContentFrame

-- Toggle Anti-Ragdoll
local AntiRagdollBtn = Instance.new("TextButton")
AntiRagdollBtn.Size = UDim2.new(1, -20, 0, 25)
AntiRagdollBtn.Position = UDim2.new(0, 10, 0, 154)
AntiRagdollBtn.BackgroundColor3 = Color3.fromRGB(30, 180, 100)
AntiRagdollBtn.TextColor3 = Color3.new(1, 1, 1)
AntiRagdollBtn.Font = Enum.Font.SourceSansBold
AntiRagdollBtn.TextSize = 17
AntiRagdollBtn.Text = "Anti Ragdoll [ON]"
AntiRagdollBtn.Parent = ContentFrame

-- Toggle Anti-Hit
local AntiHitBtn = Instance.new("TextButton")
AntiHitBtn.Size = UDim2.new(1, -20, 0, 25)
AntiHitBtn.Position = UDim2.new(0, 10, 0, 184)
AntiHitBtn.BackgroundColor3 = Color3.fromRGB(180, 70, 70)
AntiHitBtn.TextColor3 = Color3.new(1, 1, 1)
AntiHitBtn.Font = Enum.Font.SourceSansBold
AntiHitBtn.TextSize = 17
AntiHitBtn.Text = "Anti Hit [ON]"
AntiHitBtn.Parent = ContentFrame

-- Minimizar/Restaurar conteúdo
local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    ContentFrame.Visible = not minimized
    MinBtn.Text = minimized and "+" or "-"
end)

-- Fechar
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Drag customizado
do
    local dragging, dragInput, dragStart, startPos

    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = Frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    TitleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            Frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- Função para definir/salvar a posição da base
local function setBase()
    local character = LocalPlayer.Character
    if not character then return end
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end
    savedBasePosition = humanoidRootPart.Position + Vector3.new(0, 2, 0)
    SetBaseBtn.Text = "Base Saved ✓"
    task.delay(1, function()
        SetBaseBtn.Text = "Set Base Position"
    end)
end
SetBaseBtn.MouseButton1Click:Connect(setBase)

-- Função para flutuar até a base salva
local function floatToBase()
    if not savedBasePosition then
        warn("Base position not set")
        return 
    end
    floatActive = true
    local character = LocalPlayer.Character
    if not character then floatActive = false return end
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then floatActive = false return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
    end

    local startTime = tick()
    local speed = 40
    local minDistanceToStop = 3
    local targetHeight = savedBasePosition.Y

    if floatConnection then
        floatConnection:Disconnect()
    end

    floatConnection = RunService.Heartbeat:Connect(function()
        if not floatActive or not humanoidRootPart or not humanoid then
            floatConnection:Disconnect()
            return
        end

        local currentPos = humanoidRootPart.Position
        local targetPos = Vector3.new(savedBasePosition.X, targetHeight, savedBasePosition.Z)
        local direction = (targetPos - currentPos)
        local distance = direction.Magnitude
        direction = direction.Unit

        if distance < minDistanceToStop then
            floatActive = false
            humanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            floatConnection:Disconnect()
            return
        end

        if tick() - startTime > 15 then
            floatActive = false
            humanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            floatConnection:Disconnect()
            return
        end

        humanoidRootPart.Velocity = direction * speed
    end)
end
FloatBtn.MouseButton1Click:Connect(floatToBase)

-- Invisibilidade
local function tornarInvisivel()
    local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    for _, v in pairs(character:GetDescendants()) do
        if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
            v.Transparency = 1
            if v:FindFirstChildOfClass("Decal") then
                for _, decal in pairs(v:GetChildren()) do
                    if decal:IsA("Decal") then
                        decal.Transparency = 1
                    end
                end
            end
        elseif v:IsA("Accessory") then
            local handle = v:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                handle.Transparency = 1
                for _, decal in pairs(handle:GetChildren()) do
                    if decal:IsA("Decal") then
                        decal.Transparency = 1
                    end
                end
            end
        end
    end
    local head = character:FindFirstChild("Head")
    if head and head:FindFirstChild("face") then
        head.face.Transparency = 1
    end
    if character:FindFirstChild("Humanoid") then
        character.Humanoid.NameDisplayDistance = 0
        character.Humanoid.HealthDisplayDistance = 0
    end
    StarterGui:SetCore("SendNotification", {
        Title = "LuccaHub",
        Text = "Você está invisível! (Para resetar, morra ou reentre)",
        Duration = 4
    })
end
InvisBtn.MouseButton1Click:Connect(tornarInvisivel)

-- Anti Ragdoll e Anti Hit
local antiRagdollEnabled = true
local antiHitEnabled = true

local function antiRagdoll(character)
    for _, v in ipairs(character:GetChildren()) do
        if v:IsA("BoolValue") and (v.Name:lower():find("ragdoll")) then
            v.Value = false
            v:Destroy()
        end
    end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        if humanoid:GetState() == Enum.HumanoidStateType.Physics or humanoid:GetState() == Enum.HumanoidStateType.FallingDown or humanoid:GetState() == Enum.HumanoidStateType.Ragdoll then
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end
end

local function antiHit(character)
    for _, v in ipairs(character:GetChildren()) do
        if v:IsA("BoolValue") and (v.Name:lower():find("ragdoll")) then
            v.Value = false
            v:Destroy()
        end
    end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        if humanoid:GetState() == Enum.HumanoidStateType.Ragdoll or humanoid:GetState() == Enum.HumanoidStateType.FallingDown then
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
    end
end

local function protectionLoop()
    while true do
        local character = LocalPlayer.Character
        if character then
            if antiRagdollEnabled then
                antiRagdoll(character)
            end
            if antiHitEnabled then
                antiHit(character)
            end
        end
        task.wait(0.05)
    end
end

task.spawn(protectionLoop)

AntiRagdollBtn.MouseButton1Click:Connect(function()
    antiRagdollEnabled = not antiRagdollEnabled
    AntiRagdollBtn.Text = "Anti Ragdoll ["..(antiRagdollEnabled and "ON" or "OFF").."]"
    AntiRagdollBtn.BackgroundColor3 = antiRagdollEnabled and Color3.fromRGB(30, 180, 100) or Color3.fromRGB(70, 70, 70)
end)

AntiHitBtn.MouseButton1Click:Connect(function()
    antiHitEnabled = not antiHitEnabled
    AntiHitBtn.Text = "Anti Hit ["..(antiHitEnabled and "ON" or "OFF").."]"
    AntiHitBtn.BackgroundColor3 = antiHitEnabled and Color3.fromRGB(180, 70, 70) or Color3.fromRGB(70, 70, 70)
end)

LocalPlayer.CharacterAdded:Connect(function(character)
    task.wait(1)
    if antiRagdollEnabled then antiRagdoll(character) end
    if antiHitEnabled then antiHit(character) end
end)
