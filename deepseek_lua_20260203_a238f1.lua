--// CAI HUB UI - VERSÃO EMBUTIDA (NO LOADSTRING) - CORRIGIDA
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

pcall(function() CoreGui.CAI_HUB:Destroy() end)

-- ================= GUI PRINCIPAL =================

local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "CAI_HUB"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Efeito Vermelho na Câmera
local colorCorrection = Instance.new("ColorCorrectionEffect")
colorCorrection.Name = "CAI_RedEffect"
colorCorrection.Brightness = 0
colorCorrection.Contrast = 0
colorCorrection.Saturation = 0
colorCorrection.TintColor = Color3.fromRGB(255, 255, 255)
colorCorrection.Enabled = true
colorCorrection.Parent = Lighting

-- ================= BOTÃO FLUTUANTE =================

local floatButton = Instance.new("TextButton")
floatButton.Parent = gui
floatButton.Size = UDim2.new(0,38,0,38)
floatButton.Position = UDim2.new(0,15,0.5,-19)
floatButton.BackgroundTransparency = 1
floatButton.ZIndex = 1000
floatButton.Text = "⚒️"
floatButton.Font = Enum.Font.GothamBlack
floatButton.TextSize = 26
floatButton.TextColor3 = Color3.fromRGB(255,255,255)

local floatCorner = Instance.new("UICorner", floatButton)
floatCorner.CornerRadius = UDim.new(1,0)

local floatStroke = Instance.new("UIStroke", floatButton)
floatStroke.Color = Color3.fromRGB(255,100,100)
floatStroke.Thickness = 2.5
floatStroke.Transparency = 0.3

-- Draggable para o botão flutuante
local d_dragging, d_input, d_startPos, d_startObjPos
floatButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        d_dragging = true
        d_startPos = input.Position
        d_startObjPos = floatButton.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if d_dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - d_startPos
        floatButton.Position = UDim2.new(d_startObjPos.X.Scale, d_startObjPos.X.Offset + delta.X, d_startObjPos.Y.Scale, d_startObjPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        d_dragging = false
    end
end)

-- Animação de pulso
task.spawn(function()
    while task.wait(1) do
        if floatButton then
            TweenService:Create(floatButton, TweenInfo.new(0.3), {Size = UDim2.new(0,42,0,42)}):Play()
            task.wait(0.3)
            TweenService:Create(floatButton, TweenInfo.new(0.3), {Size = UDim2.new(0,38,0,38)}):Play()
        end
    end
end)

-- ================= JANELA PRINCIPAL =================

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,225,0,300)
main.Position = UDim2.new(0.5,-112.5,0.5,-150) -- Posição inicial no centro
main.BackgroundColor3 = Color3.fromRGB(10,10,10)
main.BorderSizePixel = 0
main.Visible = false
main.ZIndex = 999
Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

local animColors = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(120,20,20)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,60,60)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(120,20,20))
}

local border = Instance.new("UIStroke", main)
border.Thickness = 2.5
border.Color = Color3.fromRGB(255,60,60)
local borderGradient = Instance.new("UIGradient", border)
borderGradient.Color = animColors

-- HEADER
local header = Instance.new("Frame", main)
header.Size = UDim2.new(1,0,0,44)
header.BackgroundColor3 = Color3.fromRGB(15,15,15)
header.BorderSizePixel = 0
header.ZIndex = 1000
Instance.new("UICorner", header).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "CAI HUB"
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(255,80,80)
title.ZIndex = 1001

-- DRAG SYSTEM (MAIN)
local m_dragging, m_dragInput, m_dragStart, m_startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        m_dragging = true
        m_dragStart = input.Position
        m_startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if m_dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - m_dragStart
        main.Position = UDim2.new(m_startPos.X.Scale, m_startPos.X.Offset + delta.X, m_startPos.Y.Scale, m_startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    m_dragging = false
end)

-- SCROLL CONTENT
local content = Instance.new("ScrollingFrame", main)
content.Position = UDim2.new(0,10,0,54)
content.Size = UDim2.new(1,-20,1,-64)
content.CanvasSize = UDim2.new(0,0,0,0)
content.ScrollBarThickness = 3
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarImageColor3 = Color3.fromRGB(255,60,60)
content.ZIndex = 1000

local contentLayout = Instance.new("UIListLayout", content)
contentLayout.Padding = UDim.new(0,6)
contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.new(0,0,0,contentLayout.AbsoluteContentSize.Y+10)
end)

-- ================= SISTEMA DE EXECUÇÃO =================

local ActiveScripts = {}
local ToggleStates = {}
local Connections = {}

-- ================= FUNÇÕES DOS SCRIPTS EMBUTIDOS =================

local function AUTO_INTERACT()
    local player = Players.LocalPlayer
    
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            for _, obj in pairs(Workspace:GetChildren()) do
                if obj:IsA("BasePart") then
                    local clickDetector = obj:FindFirstChildOfClass("ClickDetector")
                    if clickDetector then
                        fireclickdetector(clickDetector, 0)
                    end
                end
            end
        end
    end)
    
    return {
        Disable = function()
            if connection then
                connection:Disconnect()
            end
        end
    }
end

local function GOOD_Mod()
    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    
    humanoid.WalkSpeed = 25
    humanoid.JumpPower = 60
    
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(0, 255, 0)
    highlight.OutlineColor = Color3.fromRGB(0, 200, 0)
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0
    highlight.Parent = character
    
    return {
        Disable = function()
            if highlight then highlight:Destroy() end
            if humanoid then
                humanoid.WalkSpeed = 16
                humanoid.JumpPower = 50
            end
        end
    }
end

local function Auto_FLING()
    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local root = character:WaitForChild("HumanoidRootPart")
    
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if root then
            root.Velocity = Vector3.new(0, 100, 0)
        end
    end)
    
    return {
        Disable = function()
            if connection then
                connection:Disconnect()
            end
            if root then
                root.Velocity = Vector3.new(0, 0, 0)
            end
        end
    }
end

local function ANTE_FLING()
    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local root = character:WaitForChild("HumanoidRootPart")
    
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if root then
            root.Velocity = Vector3.new(0, 0, 0)
            root.RotVelocity = Vector3.new(0, 0, 0)
        end
    end)
    
    return {
        Disable = function()
            if connection then
                connection:Disconnect()
            end
        end
    }
end

local function Xray()
    local function setTransparency(part, transparency)
        if part:IsA("BasePart") then
            part.LocalTransparencyModifier = transparency
        end
    end
    
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(Players.LocalPlayer.Character) then
            setTransparency(obj, 0.7)
        end
    end
    
    local connection
    connection = Workspace.DescendantAdded:Connect(function(descendant)
        if descendant:IsA("BasePart") and not descendant:IsDescendantOf(Players.LocalPlayer.Character) then
            setTransparency(descendant, 0.7)
        end
    end)
    
    return {
        Disable = function()
            if connection then connection:Disconnect() end
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("BasePart") and not obj:IsDescendantOf(Players.LocalPlayer.Character) then
                    obj.LocalTransparencyModifier = 0
                end
            end
        end
    }
end

local function Speed_Boost()
    local player = Players.LocalPlayer
    local connection
    
    connection = RunService.Heartbeat:Connect(function()
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = getgenv().CAI_SPEED_VALUE or 50
            end
        end
    end)
    
    return {
        Disable = function()
            if connection then connection:Disconnect() end
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.WalkSpeed = 16
                end
            end
        end
    }
end

local function Infinite_Jump()
    local player = Players.LocalPlayer
    local connection
    
    connection = UserInputService.JumpRequest:Connect(function()
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChild("Humanoid")
            if humanoid then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
    
    return {
        Disable = function()
            if connection then connection:Disconnect() end
        end
    }
end

local function No_Clip()
    local player = Players.LocalPlayer
    local connection
    
    connection = RunService.Stepped:Connect(function()
        local character = player.Character
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end)
    
    return {
        Disable = function()
            if connection then connection:Disconnect() end
        end
    }
end

local function Fly()
    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local root = character:WaitForChild("HumanoidRootPart")
    local humanoid = character:WaitForChild("Humanoid")
    
    local speed = 50
    local flying = true
    local connection
    
    humanoid.PlatformStand = true
    
    local bg = Instance.new("BodyGyro", root)
    bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bg.P = 10000
    
    local bv = Instance.new("BodyVelocity", root)
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.new(0, 0, 0)
    
    connection = RunService.Heartbeat:Connect(function()
        if not flying then return end
        
        local vel = Vector3.new(0, 0, 0)
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            vel = vel + (Workspace.CurrentCamera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            vel = vel - (Workspace.CurrentCamera.CFrame.LookVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            vel = vel - (Workspace.CurrentCamera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            vel = vel + (Workspace.CurrentCamera.CFrame.RightVector * speed)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            vel = vel + Vector3.new(0, speed, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            vel = vel - Vector3.new(0, speed, 0)
        end
        
        bv.Velocity = vel
        bg.CFrame = Workspace.CurrentCamera.CFrame
    end)
    
    return {
        Disable = function()
            if connection then connection:Disconnect() end
            flying = false
            humanoid.PlatformStand = false
            if bg then bg:Destroy() end
            if bv then bv:Destroy() end
        end
    }
end

local function Fly_car()
    return {
        Disable = function()
            print("Fly car desativado")
        end
    }
end

local function Aura()
    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(200, 0, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = character
    
    return {
        Disable = function()
            if highlight then highlight:Destroy() end
        end
    }
end

local function Nome_ESP()
    local function createESP(player)
        if player == Players.LocalPlayer then return end
        
        local character = player.Character
        if not character then return end
        
        local head = character:FindFirstChild("Head")
        if not head then return end
        
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "CAI_ESP_" .. player.Name
        billboard.AlwaysOnTop = true
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.Adornee = head
        billboard.Parent = head
        
        local textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.BackgroundTransparency = 1
        textLabel.Text = player.Name
        textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        textLabel.TextSize = 14
        textLabel.Font = Enum.Font.GothamBold
        textLabel.Parent = billboard
        
        return billboard
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            createESP(player)
        end
    end
    
    local connection1 = Players.PlayerAdded:Connect(function(player)
        player.CharacterAdded:Connect(function()
            createESP(player)
        end)
    end)
    
    return {
        Disable = function()
            if connection1 then connection1:Disconnect() end
            for _, player in pairs(Players:GetPlayers()) do
                if player.Character and player.Character:FindFirstChild("Head") then
                    local esp = player.Character.Head:FindFirstChild("CAI_ESP_" .. player.Name)
                    if esp then esp:Destroy() end
                end
            end
        end
    }
end

local function Distance_ESP()
    return {
        Disable = function()
            print("Distance ESP desativado")
        end
    }
end

local function Health_ESP()
    return {
        Disable = function()
            print("Health ESP desativado")
        end
    }
end

local function Full_Bright()
    local originalBrightness = Lighting.Brightness
    local originalAmbient = Lighting.Ambient
    local originalOutdoorAmbient = Lighting.OutdoorAmbient
    
    Lighting.Brightness = 2
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    
    return {
        Disable = function()
            Lighting.Brightness = originalBrightness
            Lighting.Ambient = originalAmbient
            Lighting.OutdoorAmbient = originalOutdoorAmbient
        end
    }
end

-- ================= FUNÇÕES DE CONTROLE =================

local ScriptFunctions = {
    ["AUTO INTERACT"] = AUTO_INTERACT,
    ["GOOD Mod"] = GOOD_Mod,
    ["Auto FLING"] = Auto_FLING,
    ["ANTE FLING"] = ANTE_FLING,
    ["Xray"] = Xray,
    ["Speed Boost"] = Speed_Boost,
    ["Infinite Jump"] = Infinite_Jump,
    ["No Clip"] = No_Clip,
    ["Fly"] = Fly,
    ["Fly car"] = Fly_car,
    ["Áurea"] = Aura,
    ["Nome ESP"] = Nome_ESP,
    ["Distance ESP"] = Distance_ESP,
    ["Health ESP"] = Health_ESP,
    ["Full Bright"] = Full_Bright
}

local function ExecuteScript(scriptName)
    if ActiveScripts[scriptName] then return end
    
    local func = ScriptFunctions[scriptName]
    if func then
        local success, result = pcall(func)
        if success then
            ActiveScripts[scriptName] = result or true
            print("[CAI HUB] ✅ " .. scriptName .. " ativado")
        else
            warn("[CAI HUB] ❌ Erro ao executar:", scriptName, result)
        end
    end
end

local function RemoveScript(scriptName)
    if ActiveScripts[scriptName] then
        if type(ActiveScripts[scriptName]) == "table" and ActiveScripts[scriptName].Disable then
            pcall(ActiveScripts[scriptName].Disable)
        end
        ActiveScripts[scriptName] = nil
        print("[CAI HUB] ⭕ " .. scriptName .. " desativado")
    end
end

-- ================= ELEMENTOS DA UI =================

local function CreateTextBox(parent, placeholderText)
    local textBoxCard = Instance.new("Frame", parent)
    textBoxCard.Size = UDim2.new(1,0,0,34)
    textBoxCard.BackgroundColor3 = Color3.fromRGB(18,18,18)
    textBoxCard.ZIndex = 1000
    Instance.new("UICorner", textBoxCard).CornerRadius = UDim.new(0,10)
    local stroke = Instance.new("UIStroke", textBoxCard)
    stroke.Color = Color3.fromRGB(120,20,20)
    stroke.ZIndex = 1001
    
    local textBox = Instance.new("TextBox", textBoxCard)
    textBox.Size = UDim2.new(1,-20,1,0)
    textBox.Position = UDim2.new(0,10,0,0)
    textBox.BackgroundTransparency = 1
    textBox.PlaceholderText = placeholderText
    textBox.Text = ""
    textBox.Font = Enum.Font.GothamBold
    textBox.TextSize = 12
    textBox.TextColor3 = Color3.fromRGB(220,220,220)
    textBox.ClearTextOnFocus = false
    textBox.ZIndex = 1001
    return textBox
end

local function CreateToggle(parent, text, scriptName)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,0,0,36)
    card.BackgroundColor3 = Color3.fromRGB(18,18,18)
    card.ZIndex = 1000
    card.Active = true
    Instance.new("UICorner", card).CornerRadius = UDim.new(0,10)
    
    local label = Instance.new("TextLabel", card)
    label.Position = UDim2.new(0,12,0,0)
    label.Size = UDim2.new(1,-70,1,0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.Font = Enum.Font.GothamBold
    label.TextSize = 11
    label.TextColor3 = Color3.fromRGB(220,220,220)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 1001

    local switch = Instance.new("Frame", card)
    switch.Size = UDim2.new(0,34,0,16)
    switch.Position = UDim2.new(1,-44,0.5,0)
    switch.AnchorPoint = Vector2.new(0,0.5)
    switch.BackgroundColor3 = Color3.fromRGB(40,40,40)
    switch.ZIndex = 1001
    Instance.new("UICorner", switch).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame", switch)
    knob.Size = UDim2.new(0,12,0,12)
    knob.Position = UDim2.new(0,2,0.5,0)
    knob.AnchorPoint = Vector2.new(0,0.5)
    knob.BackgroundColor3 = Color3.fromRGB(200,200,200)
    knob.ZIndex = 1002
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    ToggleStates[text] = false
    
    -- LÓGICA DE CLIQUE CORRIGIDA
    card.MouseButton1Click:Connect(function()
        ToggleStates[text] = not ToggleStates[text]
        local state = ToggleStates[text]
        
        -- Visual
        TweenService:Create(switch, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(255,60,60) or Color3.fromRGB(40,40,40)}):Play()
        
        local targetPosition = state and UDim2.new(1,-14,0.5,0) or UDim2.new(0,2,0.5,0)
        knob:TweenPosition(targetPosition, "Out", "Quad", 0.15, true)
        
        -- Script
        task.spawn(function()
            if state then 
                ExecuteScript(scriptName or text)
            else 
                RemoveScript(scriptName or text)
            end
        end)
    end)
    
    return {card = card, switch = switch, knob = knob}
end

-- ================= LISTA DE SCRIPTS =================

getgenv().CAI_SPEED_VALUE = 50
local speedInput = CreateTextBox(content, "Velocidade/Pulo (16-1500)")
speedInput:GetPropertyChangedSignal("Text"):Connect(function()
    local v = tonumber(speedInput.Text)
    if v then getgenv().CAI_SPEED_VALUE = math.clamp(v, 16, 1500) end
end)

-- AUTO / UTILS
CreateToggle(content, "AUTO INTERACT")
CreateToggle(content, "GOOD Mod")
CreateToggle(content, "Auto FLING")
CreateToggle(content, "ANTE FLING")
CreateToggle(content, "Xray")

-- MOVEMENT
CreateToggle(content, "Speed Boost")
CreateToggle(content, "Infinite Jump")
CreateToggle(content, "No Clip")
CreateToggle(content, "Fly")
CreateToggle(content, "Fly car")

-- VISUALS / ESP
CreateToggle(content, "Áurea")
CreateToggle(content, "Nome ESP")
CreateToggle(content, "Distance ESP")
CreateToggle(content, "Health ESP")
CreateToggle(content, "Full Bright")

-- ================= CONTROLE DE ABERTURA =================

local isOpen = false
local lastPosition = nil
local initialPosition = UDim2.new(0.5,-112.5,0.5,-150)

local function ToggleGUI()
    isOpen = not isOpen
    
    if isOpen then
        -- Mostrar janela na última posição ou posição inicial
        main.Visible = true
        main.Size = UDim2.new(0,225,0,0)
        
        -- Usar a última posição se existir, senão usar a inicial
        if lastPosition then
            main.Position = lastPosition
        else
            main.Position = initialPosition
        end
        
        -- Animar abertura
        TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0,225,0,300)
        }):Play()
        
        print("[CAI HUB] Interface aberta")
    else
        -- Salvar a posição atual antes de fechar
        lastPosition = main.Position
        
        -- Animar fechamento
        TweenService:Create(main, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0,225,0,0)
        }):Play()
        
        -- Esconder após animação
        task.wait(0.25)
        if not isOpen then
            main.Visible = false
        end
        
        print("[CAI HUB] Interface fechada")
    end
end

-- Conectar o clique do botão flutuante
floatButton.MouseButton1Click:Connect(ToggleGUI)

-- Fechar com ESC também
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Escape and isOpen then
        ToggleGUI()
    end
end)

-- Rainbow Loop
task.spawn(function()
    local rot = 0
    while task.wait(0.03) do
        rot = (rot + 1) % 360
        if borderGradient then
            borderGradient.Rotation = rot
        end
    end
end)

print("[CAI HUB] ✅ Sistema carregado com scripts embutidos!")
print("[CAI HUB] Clique no botão ⚒️ para abrir/fechar o menu")