-- VLASKA HUB - FLY + AUTO CLICK (mytelevlasdiv)
-- ENGLISH VERSION | VLASKA HUB | NEED CHINA VERSION PLS DM

print("VLASKA HUB |")
repeat task.wait() until game:IsLoaded()

local player = game.Players.LocalPlayer
if not player then repeat task.wait() until game.Players.LocalPlayer end

_G.Fly = false
_G.AutoClick = false
_G.AutoClickInterval = 5

-- ============================================================
-- FLY SYSTEM
-- ============================================================
local FLYING = false
local flyKeyDown = nil
local flyKeyUp = nil
local CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
local lCONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
local SPEED = 0
local iyflyspeed = 1
local QEfly = true
local flyBodyVelocity = nil
local flyBodyGyro = nil
local flyCheckConnection = nil

function NOFLY()
    FLYING = false
    if flyKeyDown then pcall(function() flyKeyDown:Disconnect() end) end
    if flyKeyUp then pcall(function() flyKeyUp:Disconnect() end) end
    if flyBodyVelocity then pcall(function() flyBodyVelocity:Destroy() end) end
    if flyBodyGyro then pcall(function() flyBodyGyro:Destroy() end) end
    if flyCheckConnection then pcall(function() flyCheckConnection:Disconnect() end) end
    if player.Character and player.Character:FindFirstChildOfClass('Humanoid') then
        local humanoid = player.Character:FindFirstChildOfClass('Humanoid')
        humanoid.PlatformStand = false
        humanoid.Sit = false
    end
    pcall(function() workspace.CurrentCamera.CameraType = Enum.CameraType.Custom end)
end

function sFLY(vfly)
    if flyKeyDown then pcall(function() flyKeyDown:Disconnect() end) end
    if flyKeyUp then pcall(function() flyKeyUp:Disconnect() end) end
    if flyCheckConnection then pcall(function() flyCheckConnection:Disconnect() end) end

    local T = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not T then return end
    
    CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
    lCONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
    SPEED = 0

    local function FLY()
        FLYING = true
        local BG = Instance.new('BodyGyro')
        local BV = Instance.new('BodyVelocity')
        BG.P = 9e4
        BG.Parent = T
        BV.Parent = T
        BG.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        BG.cframe = T.CFrame
        BV.velocity = Vector3.new(0, 0, 0)
        BV.maxForce = Vector3.new(9e9, 9e9, 9e9)
        flyBodyVelocity = BV
        flyBodyGyro = BG
        
        if player.Character and player.Character:FindFirstChildOfClass('Humanoid') then
            local humanoid = player.Character:FindFirstChildOfClass('Humanoid')
            humanoid.PlatformStand = false
            humanoid.Sit = false
        end
        
        task.spawn(function()
            repeat task.wait()
                if not vfly and player.Character and player.Character:FindFirstChildOfClass('Humanoid') then
                    local humanoid = player.Character:FindFirstChildOfClass('Humanoid')
                    humanoid.PlatformStand = true
                    humanoid.Sit = false
                end
                
                if CONTROL.L + CONTROL.R ~= 0 or CONTROL.F + CONTROL.B ~= 0 or CONTROL.Q + CONTROL.E ~= 0 then
                    SPEED = 50
                elseif not (CONTROL.L + CONTROL.R ~= 0 or CONTROL.F + CONTROL.B ~= 0 or CONTROL.Q + CONTROL.E ~= 0) and SPEED ~= 0 then
                    SPEED = 0
                end
                
                local cam = workspace.CurrentCamera
                if cam and BG and BV then
                    local lookVector = cam.CoordinateFrame.lookVector
                    local rightVector = cam.CoordinateFrame.RightVector
                    local upVector = cam.CoordinateFrame.UpVector
                    
                    local velocity = Vector3.new(0, 0, 0)
                    velocity = velocity + lookVector * (CONTROL.F + CONTROL.B) * SPEED
                    velocity = velocity + rightVector * (CONTROL.L + CONTROL.R) * SPEED
                    velocity = velocity + upVector * (CONTROL.Q + CONTROL.E) * SPEED * 0.5
                    
                    BV.velocity = velocity
                    BG.cframe = cam.CoordinateFrame
                end
            until not FLYING
            
            CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
            lCONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
            SPEED = 0
            if BG then BG:Destroy() end
            if BV then BV:Destroy() end
            if player.Character and player.Character:FindFirstChildOfClass('Humanoid') then
                local humanoid = player.Character:FindFirstChildOfClass('Humanoid')
                humanoid.PlatformStand = false
                humanoid.Sit = false
            end
        end)
    end
    
    local mouse = player:GetMouse()
    if not mouse then return end
    
    flyKeyDown = mouse.KeyDown:Connect(function(KEY)
        local k = KEY:lower()
        if k == 'w' then CONTROL.F = iyflyspeed
        elseif k == 's' then CONTROL.B = -iyflyspeed
        elseif k == 'a' then CONTROL.L = -iyflyspeed
        elseif k == 'd' then CONTROL.R = iyflyspeed
        elseif QEfly and k == 'e' then CONTROL.Q = iyflyspeed * 2
        elseif QEfly and k == 'q' then CONTROL.E = -iyflyspeed * 2
        end
        pcall(function() workspace.CurrentCamera.CameraType = Enum.CameraType.Track end)
    end)
    
    flyKeyUp = mouse.KeyUp:Connect(function(KEY)
        local k = KEY:lower()
        if k == 'w' then CONTROL.F = 0
        elseif k == 's' then CONTROL.B = 0
        elseif k == 'a' then CONTROL.L = 0
        elseif k == 'd' then CONTROL.R = 0
        elseif k == 'e' then CONTROL.Q = 0
        elseif k == 'q' then CONTROL.E = 0
        end
    end)
    
    flyCheckConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if FLYING and player.Character then
            local humanoid = player.Character:FindFirstChildOfClass('Humanoid')
            if humanoid and humanoid.Sit then
                humanoid.Sit = false
            end
        end
    end)
    
    FLY()
end

-- ============================================================
-- AUTO CLICK SYSTEM
-- ============================================================
local autoClickRunning = false
local autoClickConnection = nil

function StartAutoClick()
    if autoClickRunning then return end
    autoClickRunning = true
    
    autoClickConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not _G.AutoClick then 
            autoClickRunning = false
            if autoClickConnection then 
                autoClickConnection:Disconnect() 
                autoClickConnection = nil 
            end
            return 
        end
        
        pcall(function()
            local mouse = player:GetMouse()
            if mouse then
                mouse.Button1Down:Fire()
                task.wait(0.05)
                mouse.Button1Up:Fire()
                task.wait(0.05)
                mouse.Button1Down:Fire()
                task.wait(0.05)
                mouse.Button1Up:Fire()
            end
        end)
        
        pcall(function()
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.05)
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 1)
            task.wait(0.05)
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.05)
            game:GetService("VirtualInputManager"):SendMouseButtonEvent(0, 0, 0, false, game, 1)
        end)
    end)
    
    task.spawn(function()
        while _G.AutoClick and autoClickRunning do
            task.wait(_G.AutoClickInterval or 5)
        end
    end)
end

function StopAutoClick()
    autoClickRunning = false
    if autoClickConnection then 
        autoClickConnection:Disconnect() 
        autoClickConnection = nil 
    end
end

-- ============================================================
-- GUI - DARK ANIMATED WITH "V" ICON
-- ============================================================
local screenGui = nil
local mainFrame = nil
local iconGui = nil

local function CreateIcon()
    if iconGui then iconGui:Destroy() end
    iconGui = Instance.new("ScreenGui")
    iconGui.Name = "VlaskaHubIcon"
    iconGui.ResetOnSpawn = false
    iconGui.Parent = player:WaitForChild("PlayerGui")
    iconGui.Enabled = true

    local iconBtn = Instance.new("TextButton")
    iconBtn.Size = UDim2.new(0, 50, 0, 50)
    iconBtn.Position = UDim2.new(1, -65, 0, 15)
    iconBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
    iconBtn.BackgroundTransparency = 0.1
    iconBtn.Text = "V"
    iconBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
    iconBtn.TextScaled = true
    iconBtn.Font = Enum.Font.GothamBold
    iconBtn.Parent = iconGui

    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(1, 1)
    iconCorner.Parent = iconBtn

    -- Glow border for icon
    local iconGlow = Instance.new("Frame")
    iconGlow.Size = UDim2.new(1, 4, 1, 4)
    iconGlow.Position = UDim2.new(0, -2, 0, -2)
    iconGlow.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    iconGlow.BackgroundTransparency = 0.85
    iconGlow.BorderSizePixel = 0
    iconGlow.Parent = iconBtn

    local iconGlowCorner = Instance.new("UICorner")
    iconGlowCorner.CornerRadius = UDim.new(1, 1)
    iconGlowCorner.Parent = iconGlow

    -- Status dot
    local statusDot = Instance.new("Frame")
    statusDot.Size = UDim2.new(0, 10, 0, 10)
    statusDot.Position = UDim2.new(0, 2, 0, 2)
    statusDot.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
    statusDot.BackgroundTransparency = 0
    statusDot.Parent = iconBtn

    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 1)
    dotCorner.Parent = statusDot

    -- Update status dot
    task.spawn(function()
        while iconGui and iconGui.Parent do
            if _G.Fly or _G.AutoClick then
                statusDot.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
            else
                statusDot.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
            end
            task.wait(0.5)
        end
    end)

    iconBtn.MouseButton1Click:Connect(function()
        if screenGui then
            screenGui.Enabled = true
            iconGui:Destroy()
            iconGui = nil
            -- Re-animate open
            if mainFrame then
                game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                    Size = UDim2.new(0, 340, 0, 230),
                    Position = UDim2.new(0.5, -170, 0.5, -115)
                }):Play()
            end
        end
    end)

    return iconGui
end

local function CreateGUI()
    local oldGui = player:FindFirstChild("VlaskaHubGUI")
    if oldGui then oldGui:Destroy() end

    screenGui = Instance.new("ScreenGui")
    screenGui.Name = "VlaskaHubGUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player:WaitForChild("PlayerGui")
    screenGui.Enabled = true

    -- Backdrop
    local backdrop = Instance.new("Frame")
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    backdrop.BackgroundTransparency = 0.5
    backdrop.Parent = screenGui

    -- Main Frame
    mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 0, 0, 0)
    mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
    mainFrame.BackgroundTransparency = 0.15
    mainFrame.BorderSizePixel = 0
    mainFrame.ClipsDescendants = true
    mainFrame.Parent = screenGui

    -- Animate Open
    game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
        Size = UDim2.new(0, 340, 0, 230),
        Position = UDim2.new(0.5, -170, 0.5, -115)
    }):Play()

    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, 16)
    mainCorner.Parent = mainFrame

    -- Glow Border
    local glow = Instance.new("Frame")
    glow.Size = UDim2.new(1, 4, 1, 4)
    glow.Position = UDim2.new(0, -2, 0, -2)
    glow.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
    glow.BackgroundTransparency = 0.85
    glow.BorderSizePixel = 0
    glow.Parent = mainFrame

    local glowCorner = Instance.new("UICorner")
    glowCorner.CornerRadius = UDim.new(0, 18)
    glowCorner.Parent = glow

    -- Title Bar
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 45)
    titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 50)
    titleBar.BackgroundTransparency = 0.1
    titleBar.Parent = mainFrame

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 16)
    titleCorner.Parent = titleBar

    local titleText = Instance.new("TextLabel")
    titleText.Size = UDim2.new(1, -80, 1, 0)
    titleText.Position = UDim2.new(0, 15, 0, 0)
    titleText.BackgroundTransparency = 1
    titleText.Text = "⚡ VLASKA HUB"
    titleText.TextColor3 = Color3.fromRGB(0, 200, 255)
    titleText.TextScaled = true
    titleText.Font = Enum.Font.GothamBold
    titleText.TextXAlignment = Enum.TextXAlignment.Left
    titleText.Parent = titleBar

    -- Minimize Button (to Icon)
    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, 28, 0, 28)
    minBtn.Position = UDim2.new(1, -68, 0, 8)
    minBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    minBtn.Text = "─"
    minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minBtn.TextScaled = true
    minBtn.Font = Enum.Font.GothamBold
    minBtn.Parent = titleBar

    local minCorner = Instance.new("UICorner")
    minCorner.CornerRadius = UDim.new(0, 8)
    minCorner.Parent = minBtn

    minBtn.MouseButton1Click:Connect(function()
        -- Animate close
        game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        task.wait(0.3)
        screenGui.Enabled = false
        CreateIcon()
    end)

    -- Close Button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 28, 0, 28)
    closeBtn.Position = UDim2.new(1, -35, 0, 8)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    closeBtn.Text = "✕"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.TextScaled = true
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = titleBar

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = closeBtn

    closeBtn.MouseButton1Click:Connect(function()
        game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }):Play()
        task.wait(0.3)
        StopAutoClick()
        NOFLY()
        screenGui:Destroy()
        if iconGui then iconGui:Destroy() end
    end)

    -- Drag
    local dragging = false
    local dragStart = nil
    local startPos = nil

    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
        end
    end)

    titleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            mainFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    -- Content
    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, -20, 1, -55)
    contentFrame.Position = UDim2.new(0, 10, 0, 50)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent = mainFrame

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Size = UDim2.new(1, 0, 1, 0)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.ScrollBarThickness = 3
    scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 200)
    scrollFrame.Parent = contentFrame

    local scrollLayout = Instance.new("UIListLayout")
    scrollLayout.SortOrder = Enum.SortOrder.LayoutOrder
    scrollLayout.Padding = UDim.new(0, 10)
    scrollLayout.Parent = scrollFrame

    -- Toggle Creator
    local function createToggle(label, varName, defaultVal, color)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 38)
        row.BackgroundColor3 = Color3.fromRGB(25, 25, 50)
        row.BackgroundTransparency = 0.2
        row.Parent = scrollFrame
        
        local rowCorner = Instance.new("UICorner")
        rowCorner.CornerRadius = UDim.new(0, 8)
        rowCorner.Parent = row

        local labelText = Instance.new("TextLabel")
        labelText.Size = UDim2.new(0.6, 0, 1, 0)
        labelText.BackgroundTransparency = 1
        labelText.Text = label
        labelText.TextColor3 = Color3.fromRGB(220, 220, 240)
        labelText.TextScaled = true
        labelText.Font = Enum.Font.Gotham
        labelText.TextXAlignment = Enum.TextXAlignment.Left
        labelText.Parent = row

        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.new(0, 55, 0, 26)
        toggleBtn.Position = UDim2.new(1, -60, 0.5, -13)
        toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        toggleBtn.Text = "OFF"
        toggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        toggleBtn.TextScaled = true
        toggleBtn.Font = Enum.Font.GothamBold
        toggleBtn.Parent = row

        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 6)
        btnCorner.Parent = toggleBtn

        local state = false
        local onColor = color or Color3.fromRGB(0, 200, 100)

        local function updateToggle()
            if state then
                toggleBtn.BackgroundColor3 = onColor
                toggleBtn.Text = "ON"
                toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
                toggleBtn.Text = "OFF"
                toggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
            if varName then
                _G[varName] = state
                if varName == "Fly" then
                    if state then sFLY(true) else NOFLY() end
                end
                if varName == "AutoClick" then
                    if state then StartAutoClick() else StopAutoClick() end
                end
            end
        end

        toggleBtn.MouseButton1Click:Connect(function()
            state = not state
            updateToggle()
        end)

        updateToggle()
        return toggleBtn
    end

    -- Toggles
    createToggle("🪁 Fly (WASD + Q/E)", "Fly", false, Color3.fromRGB(0, 200, 255))
    createToggle("🖱️ Auto Click (Double Click)", "AutoClick", false, Color3.fromRGB(255, 200, 50))

    -- Info
    local infoFrame = Instance.new("Frame")
    infoFrame.Size = UDim2.new(1, 0, 0, 30)
    infoFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    infoFrame.BackgroundTransparency = 0.2
    infoFrame.Parent = scrollFrame

    local infoLabel = Instance.new("TextLabel")
    infoLabel.Size = UDim2.new(1, 0, 1, 0)
    infoLabel.BackgroundTransparency = 1
    infoLabel.Text = "🔄 5s interval · Double Click Left"
    infoLabel.TextColor3 = Color3.fromRGB(150, 150, 200)
    infoLabel.TextScaled = true
    infoLabel.Font = Enum.Font.Gotham
    infoLabel.Parent = infoFrame

    -- Status Bar
    local statusBar = Instance.new("Frame")
    statusBar.Size = UDim2.new(1, 0, 0, 25)
    statusBar.Position = UDim2.new(0, 0, 1, -25)
    statusBar.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
    statusBar.BackgroundTransparency = 0.2
    statusBar.Parent = mainFrame

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, 0, 1, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "● READY"
    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
    statusLabel.TextScaled = true
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.Parent = statusBar

    -- Update status
    task.spawn(function()
        while screenGui and screenGui.Parent do
            if _G.Fly and _G.AutoClick then
                statusLabel.Text = "● FLY + AUTO CLICK"
                statusLabel.TextColor3 = Color3.fromRGB(0, 255, 200)
            elseif _G.Fly then
                statusLabel.Text = "● FLYING"
                statusLabel.TextColor3 = Color3.fromRGB(0, 200, 255)
            elseif _G.AutoClick then
                statusLabel.Text = "● AUTO CLICK"
                statusLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
            else
                statusLabel.Text = "● READY"
                statusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
            end
            task.wait(0.5)
        end
    end)

    return screenGui
end

-- ============================================================
-- CREATE GUI
-- ============================================================
CreateGUI()

print("=== VLASKA HUB - FLY + AUTO CLICK ===")
print("Fly: WASD + Q/E")
print("Auto Click: 5s interval, Double Click Left")
print("Minimize: Click ─ to show V icon")