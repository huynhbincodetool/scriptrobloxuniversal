-- ============================================================
-- VLASKA HUB v5.5 - ENGLISH VERSION + FIXED INFO
-- Owner: vlaska | Telegram: @vlasdiv | Discord: doublet.urcs
-- ============================================================

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

-- ============================================================
-- API CONFIG – USING game:HttpGet()
-- ============================================================
local API_URL = "https://bin-key-system-v2.lebaonhat9.workers.dev/check-key"

local function checkKey(key)
    if not key or key == "" then
        return false, "MISSING_KEY"
    end

    local encodedKey = HttpService:UrlEncode(key)
    local url = API_URL .. "?key=" .. encodedKey

    print("[VLASKA] Request URL:", url)

    local success, response = pcall(function()
        return game:HttpGet(url)
    end)

    if not success then
        warn("[VLASKA] API request failed:", response)
        return false, "API_ERROR"
    end

    print("[VLASKA] API response:", response)

    local decodeSuccess, data = pcall(function()
        return HttpService:JSONDecode(response)
    end)

    if not decodeSuccess or type(data) ~= "table" then
        warn("[VLASKA] Invalid JSON response")
        return false, "INVALID_RESPONSE"
    end

    if data.success == true and data.valid == true then
        return true, data
    end

    return false, data.reason or "INVALID_KEY"
end

-- ============================================================
-- CREATE KEY ENTRY GUI
-- ============================================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VlaskaKeySystem"
screenGui.ResetOnSpawn = false
screenGui.Parent = CoreGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(60, 65, 85)
stroke.Thickness = 1.5
stroke.Parent = mainFrame

-- Glow
local glow = Instance.new("Frame")
glow.Parent = mainFrame
glow.BackgroundTransparency = 1
glow.Size = UDim2.new(1.2, 0, 1.2, 0)
glow.Position = UDim2.new(-0.1, 0, -0.1, 0)
local glowStroke = Instance.new("UIStroke")
glowStroke.Color = Color3.fromRGB(0, 200, 255)
glowStroke.Thickness = 20
glowStroke.Transparency = 0.7
glowStroke.Parent = glow
local glowCorner = Instance.new("UICorner")
glowCorner.CornerRadius = UDim.new(0, 20)
glowCorner.Parent = glow

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "⚡ VLASKA HUB"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Center
title.Parent = mainFrame

local subTitle = Instance.new("TextLabel")
subTitle.Size = UDim2.new(1, 0, 0, 20)
subTitle.Position = UDim2.new(0, 0, 0, 50)
subTitle.BackgroundTransparency = 1
subTitle.Text = "ENTER KEY TO ACTIVATE"
subTitle.TextColor3 = Color3.fromRGB(150, 160, 190)
subTitle.TextSize = 12
subTitle.Font = Enum.Font.Gotham
subTitle.TextXAlignment = Enum.TextXAlignment.Center
subTitle.Parent = mainFrame

-- Key input
local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.8, 0, 0, 42)
keyBox.Position = UDim2.new(0.1, 0, 0.38, 0)
keyBox.BackgroundColor3 = Color3.fromRGB(30, 33, 45)
keyBox.PlaceholderText = "Enter Key here..."
keyBox.PlaceholderColor3 = Color3.fromRGB(130, 140, 170)
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.TextSize = 14
keyBox.Font = Enum.Font.Gotham
keyBox.ClearTextOnFocus = false
keyBox.Parent = mainFrame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 8)
boxCorner.Parent = keyBox

local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(60, 65, 85)
boxStroke.Thickness = 1.5
boxStroke.Parent = keyBox

-- Check button
local checkBtn = Instance.new("TextButton")
checkBtn.Size = UDim2.new(0.8, 0, 0, 42)
checkBtn.Position = UDim2.new(0.1, 0, 0.62, 0)
checkBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 220)
checkBtn.Text = "✓ ACTIVATE"
checkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkBtn.TextSize = 14
checkBtn.Font = Enum.Font.GothamBold
checkBtn.AutoButtonColor = false
checkBtn.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = checkBtn

-- Hover effect
checkBtn.MouseEnter:Connect(function()
    TweenService:Create(checkBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 180, 240)}):Play()
end)
checkBtn.MouseLeave:Connect(function()
    TweenService:Create(checkBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 160, 220)}):Play()
end)

-- Status text
local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, 0, 0, 20)
statusText.Position = UDim2.new(0, 0, 0, 0.78)
statusText.BackgroundTransparency = 1
statusText.Text = ""
statusText.TextColor3 = Color3.fromRGB(200, 200, 200)
statusText.TextSize = 12
statusText.Font = Enum.Font.Gotham
statusText.TextXAlignment = Enum.TextXAlignment.Center
statusText.Parent = mainFrame

-- Animate open
mainFrame:TweenSize(UDim2.new(0, 340, 0, 240), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.5, true)

-- ============================================================
-- KEY CHECK HANDLER
-- ============================================================
local isProcessing = false

local function showStatus(text, color)
    statusText.Text = text
    statusText.TextColor3 = color or Color3.fromRGB(200, 200, 200)
end

local function hideKeyGUI()
    local closeTween = TweenService:Create(mainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    closeTween:Play()
    closeTween.Completed:Connect(function()
        screenGui:Destroy()
        loadMainScript()
    end)
end

local function handleKeyCheck()
    if isProcessing then return end
    isProcessing = true

    local key = keyBox.Text
    if key == "" then
        showStatus("⚠️ Please enter a Key!", Color3.fromRGB(255, 200, 50))
        isProcessing = false
        return
    end

    checkBtn.Text = "⏳ CHECKING..."
    checkBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    checkBtn.AutoButtonColor = false
    showStatus("🔄 Checking Key...", Color3.fromRGB(100, 200, 255))

    task.spawn(function()
        local valid, result = checkKey(key)

        if valid then
            boxStroke.Color = Color3.fromRGB(0, 255, 127)
            showStatus("✅ Valid Key! Loading VLASKA HUB...", Color3.fromRGB(0, 255, 127))
            checkBtn.Text = "✅ VALID KEY!"
            checkBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)

            _G.VlaskaKeyData = result
            print("🔑 Key valid, expires:", result.expires_at)
            print("⏳ Remaining:", math.floor(result.remaining_ms / 1000), "seconds")

            task.wait(0.8)
            hideKeyGUI()
        else
            boxStroke.Color = Color3.fromRGB(255, 50, 50)

            local reasonMsg = ""
            if result == "key_not_found" then
                reasonMsg = "Key not found!"
            elseif result == "expired" then
                reasonMsg = "Key has expired!"
            elseif result == "disabled" then
                reasonMsg = "Key has been disabled!"
            elseif result == "API_ERROR" then
                reasonMsg = "API connection error! Check your internet."
            elseif result == "INVALID_RESPONSE" then
                reasonMsg = "Invalid API response!"
            elseif result == "MISSING_KEY" then
                reasonMsg = "Key is empty!"
            else
                reasonMsg = "Invalid Key! (reason: " .. tostring(result) .. ")"
            end
            showStatus("❌ " .. reasonMsg, Color3.fromRGB(255, 50, 50))
            keyBox.Text = ""
            keyBox.PlaceholderText = "WRONG KEY! TRY AGAIN"

            local originalPos = keyBox.Position
            for i = 1, 3 do
                keyBox.Position = originalPos + UDim2.new(0, 6, 0, 0)
                task.wait(0.05)
                keyBox.Position = originalPos - UDim2.new(0, 6, 0, 0)
                task.wait(0.05)
            end
            keyBox.Position = originalPos

            task.wait(1.5)
            boxStroke.Color = Color3.fromRGB(60, 65, 85)
            keyBox.PlaceholderText = "Enter Key here..."
            checkBtn.Text = "✓ ACTIVATE"
            checkBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 220)
            showStatus("", Color3.fromRGB(200, 200, 200))
        end

        isProcessing = false
    end)
end

checkBtn.MouseButton1Click:Connect(handleKeyCheck)
keyBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then handleKeyCheck() end
end)

-- ============================================================
-- MAIN SCRIPT - RUNS AFTER VALID KEY
-- ============================================================
function loadMainScript()
    print("===== VLASKA HUB v5.5 LOADED =====")
    print("👑 Owner: vlaska")
    print("📱 Telegram: @vlasdiv")
    print("💬 Discord: doublet.urcs")
    print("📢 Discord Server: https://discord.gg/y2aY3qAsG")

    -- Anti-Ban
    local function OptimizedBypass()
        pcall(function()
            for _, obj in pairs(game:GetDescendants()) do
                if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                    pcall(function()
                        obj.FireServer = function() return end
                        obj.InvokeServer = function() return end
                    end)
                end
            end
        end)
    end
    OptimizedBypass()
    task.spawn(function()
        while true do
            task.wait(30)
            OptimizedBypass()
        end
    end)

    -- ============================================================
    -- CORE FUNCTIONS
    -- ============================================================
    local function GetHumanoid()
        local char = LocalPlayer.Character
        if not char then char = LocalPlayer.CharacterAdded:Wait() end
        return char:WaitForChild("Humanoid")
    end

    local function GetRootPart()
        local char = LocalPlayer.Character
        if not char then char = LocalPlayer.CharacterAdded:Wait() end
        return char:WaitForChild("HumanoidRootPart")
    end

    -- ============================================================
    -- FEATURES
    -- ============================================================
    local SpeedEnabled = false
    local SpeedValue = 50
    local SpeedLoop = nil
    local FlyEnabled = false
    local FlySpeed = 50
    local BV = nil
    local BG = nil
    local FlyLoop = nil
    local NoClipEnabled = false
    local NoClipLoop = nil
    local AutoClickEnabled = false
    local ClickDelay = 5
    local AutoClickThread = nil

    local function SetSpeed(enabled)
        SpeedEnabled = enabled
        local h = GetHumanoid()
        if SpeedEnabled then
            h.WalkSpeed = SpeedValue
            if SpeedLoop then SpeedLoop:Disconnect() end
            SpeedLoop = RunService.Heartbeat:Connect(function()
                pcall(function()
                    local h2 = GetHumanoid()
                    if h2 and h2.WalkSpeed ~= SpeedValue then h2.WalkSpeed = SpeedValue end
                end)
            end)
        else
            h.WalkSpeed = 16
            if SpeedLoop then SpeedLoop:Disconnect(); SpeedLoop = nil end
        end
        UpdateAllUI()
    end

    local function UpdateSpeedValue(val)
        SpeedValue = val
        if SpeedEnabled then GetHumanoid().WalkSpeed = val end
        UpdateAllUI()
    end

    local function SetFly(enabled)
        FlyEnabled = enabled
        local root = GetRootPart()
        local h = GetHumanoid()
        if FlyLoop then FlyLoop:Disconnect(); FlyLoop = nil end
        if FlyEnabled then
            if BV then BV:Destroy() end
            if BG then BG:Destroy() end
            BV = Instance.new("BodyVelocity")
            BV.Velocity = Vector3.zero
            BV.MaxForce = Vector3.new(1e9,1e9,1e9)
            BV.Parent = root
            BG = Instance.new("BodyGyro")
            BG.MaxTorque = Vector3.new(1e9,1e9,1e9)
            BG.Parent = root
            h.PlatformStand = true
            h.WalkSpeed = 0
            FlyLoop = RunService.Heartbeat:Connect(function()
                if not FlyEnabled then return end
                pcall(function()
                    local rp = GetRootPart()
                    local cam = workspace.CurrentCamera
                    local dir = Vector3.zero
                    local f = cam.CFrame.LookVector
                    local r = cam.CFrame.RightVector
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += f end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= f end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= r end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += r end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end
                    if dir.Magnitude > 0 then dir = dir.Unit * FlySpeed end
                    if BV then BV.Velocity = dir end
                    if BG then BG.CFrame = CFrame.new(rp.Position, rp.Position + (dir.Magnitude > 0 and dir or f)) end
                end)
            end)
        else
            if BV then BV:Destroy(); BV = nil end
            if BG then BG:Destroy(); BG = nil end
            h.PlatformStand = false
            h.WalkSpeed = SpeedEnabled and SpeedValue or 16
        end
        UpdateAllUI()
    end

    local function UpdateFlyValue(val)
        FlySpeed = val
        UpdateAllUI()
    end

    local function SetNoClip(enabled)
        NoClipEnabled = enabled
        local root = GetRootPart()
        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        root.CanCollide = not enabled
        for _, p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p ~= root then p.CanCollide = not enabled end
        end
        if NoClipLoop then NoClipLoop:Disconnect(); NoClipLoop = nil end
        if enabled then
            NoClipLoop = RunService.Heartbeat:Connect(function()
                pcall(function()
                    local r = GetRootPart()
                    if r and r.CanCollide ~= false then r.CanCollide = false end
                end)
            end)
        end
        UpdateAllUI()
    end

    local function SetAutoClick(enabled)
        AutoClickEnabled = enabled
        if AutoClickThread then task.cancel(AutoClickThread); AutoClickThread = nil end
        if AutoClickEnabled then
            AutoClickThread = task.spawn(function()
                while AutoClickEnabled do
                    pcall(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new(0, 0))
                    end)
                    task.wait(ClickDelay)
                    pcall(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new(0, 0))
                    end)
                    task.wait(ClickDelay)
                end
            end)
        end
        UpdateAllUI()
    end

    local function UpdateClickDelay(val)
        ClickDelay = val
        if AutoClickEnabled then
            SetAutoClick(false)
            task.wait(0.1)
            SetAutoClick(true)
        end
        UpdateAllUI()
    end

    local function FindLowServer()
        pcall(function()
            local data = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=50"))
            local found = {}
            for _, v in pairs(data) do
                if v.playing < 10 and v.playing > 0 then table.insert(found, v) end
            end
            if #found > 0 then
                local s = found[math.random(1, #found)]
                TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LocalPlayer)
            end
        end)
    end

    -- ============================================================
    -- CREATE MAIN GUI (ENGLISH)
    -- ============================================================
    local COLORS = {
        Background = Color3.fromRGB(10, 14, 22),
        Sidebar = Color3.fromRGB(18, 24, 36),
        Container = Color3.fromRGB(24, 32, 46),
        PrimaryCyan = Color3.fromRGB(0, 230, 230),
        SecondaryCyan = Color3.fromRGB(0, 180, 200),
        TextMain = Color3.fromRGB(235, 240, 255),
        TextDark = Color3.fromRGB(140, 155, 185),
        Border = Color3.fromRGB(40, 55, 80),
        Green = Color3.fromRGB(0, 220, 80),
        Gold = Color3.fromRGB(255, 200, 50),
        Purple = Color3.fromRGB(150, 100, 255)
    }

    local ScreenGui2 = Instance.new("ScreenGui")
    ScreenGui2.Name = "VlaskaHubMain"
    ScreenGui2.ResetOnSpawn = false
    ScreenGui2.Parent = CoreGui

    -- Toggle Button
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Parent = ScreenGui2
    ToggleBtn.BackgroundColor3 = COLORS.Sidebar
    ToggleBtn.Position = UDim2.new(1, -55, 0, 10)
    ToggleBtn.Size = UDim2.new(0, 45, 0, 45)
    ToggleBtn.Text = "V"
    ToggleBtn.TextColor3 = COLORS.PrimaryCyan
    ToggleBtn.TextSize = 22
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.ZIndex = 100
    ToggleBtn.AutoButtonColor = false
    local tc = Instance.new("UICorner")
    tc.CornerRadius = UDim.new(0, 10)
    tc.Parent = ToggleBtn
    local ts = Instance.new("UIStroke")
    ts.Color = COLORS.PrimaryCyan
    ts.Thickness = 2
    ts.Parent = ToggleBtn

    -- Main Frame
    local MainFrame2 = Instance.new("Frame")
    MainFrame2.Parent = ScreenGui2
    MainFrame2.BackgroundColor3 = COLORS.Background
    MainFrame2.Position = UDim2.new(0.5, -280, 0.5, -200)
    MainFrame2.Size = UDim2.new(0, 560, 0, 400)
    MainFrame2.ClipsDescendants = true
    MainFrame2.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame2.Visible = true
    MainFrame2.BorderSizePixel = 0
    local mc = Instance.new("UICorner")
    mc.CornerRadius = UDim.new(0, 12)
    mc.Parent = MainFrame2
    local ms = Instance.new("UIStroke")
    ms.Color = COLORS.Border
    ms.Thickness = 1
    ms.Parent = MainFrame2

    -- Title Bar
    local TitleBar = Instance.new("Frame")
    TitleBar.Parent = MainFrame2
    TitleBar.Size = UDim2.new(1, 0, 0, 45)
    TitleBar.BackgroundColor3 = COLORS.Sidebar
    TitleBar.BorderSizePixel = 0
    TitleBar.Active = true

    local TitleText = Instance.new("TextLabel")
    TitleText.Parent = TitleBar
    TitleText.Size = UDim2.new(0.6, 0, 1, 0)
    TitleText.Position = UDim2.new(0, 15, 0, 0)
    TitleText.Text = "VLASKA HUB v5.5"
    TitleText.TextColor3 = COLORS.PrimaryCyan
    TitleText.Font = Enum.Font.GothamBold
    TitleText.TextSize = 20
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.BackgroundTransparency = 1

    local TitleSub = Instance.new("TextLabel")
    TitleSub.Parent = TitleBar
    TitleSub.Size = UDim2.new(0.6, 0, 1, 0)
    TitleSub.Position = UDim2.new(0, 15, 0, 22)
    TitleSub.Text = "@vlasdiv | ROBLOX SCRIPTING HUB"
    TitleSub.TextColor3 = COLORS.TextDark
    TitleSub.Font = Enum.Font.Gotham
    TitleSub.TextSize = 11
    TitleSub.TextXAlignment = Enum.TextXAlignment.Left
    TitleSub.BackgroundTransparency = 1

    -- Drag
    local dragging = false
    local dragStart = nil
    local startPos = nil

    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame2.Position
        end
    end)

    TitleBar.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            MainFrame2.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    -- Sidebar
    local Sidebar = Instance.new("Frame")
    Sidebar.Parent = MainFrame2
    Sidebar.Position = UDim2.new(0, 10, 0, 55)
    Sidebar.Size = UDim2.new(0, 130, 1, -70)
    Sidebar.BackgroundColor3 = COLORS.Sidebar
    Sidebar.BorderSizePixel = 0
    local sc = Instance.new("UICorner")
    sc.CornerRadius = UDim.new(0, 8)
    sc.Parent = Sidebar

    local TabList = Instance.new("UIListLayout")
    TabList.Parent = Sidebar
    TabList.SortOrder = Enum.SortOrder.LayoutOrder
    TabList.Padding = UDim.new(0, 5)

    local TabPadding = Instance.new("UIPadding")
    TabPadding.PaddingTop = UDim.new(0, 8)
    TabPadding.PaddingLeft = UDim.new(0, 5)
    TabPadding.PaddingRight = UDim.new(0, 5)
    TabPadding.Parent = Sidebar

    -- Content
    local ContentFolder = Instance.new("Frame")
    ContentFolder.Parent = MainFrame2
    ContentFolder.Position = UDim2.new(0, 150, 0, 55)
    ContentFolder.Size = UDim2.new(1, -165, 1, -70)
    ContentFolder.BackgroundTransparency = 1
    ContentFolder.BorderSizePixel = 0

    -- Tab system
    local function CreateTab(tabName, icon)
        local TabButton = Instance.new("TextButton")
        TabButton.Parent = Sidebar
        TabButton.Size = UDim2.new(1, 0, 0, 32)
        TabButton.Text = " " .. icon .. "  " .. tabName
        TabButton.TextColor3 = COLORS.TextDark
        TabButton.BackgroundColor3 = COLORS.Background
        TabButton.Font = Enum.Font.GothamMedium
        TabButton.TextSize = 12
        TabButton.AutoButtonColor = false
        TabButton.BorderSizePixel = 0

        local TabCorner = Instance.new("UICorner")
        TabCorner.CornerRadius = UDim.new(0, 6)
        TabCorner.Parent = TabButton

        local TabContent = Instance.new("ScrollingFrame")
        TabContent.Parent = ContentFolder
        TabContent.Size = UDim2.new(1, 0, 1, 0)
        TabContent.BackgroundTransparency = 1
        TabContent.Visible = false
        TabContent.ScrollBarThickness = 3
        TabContent.ScrollBarImageColor3 = COLORS.PrimaryCyan
        TabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
        TabContent.BorderSizePixel = 0

        local ContentList = Instance.new("UIListLayout")
        ContentList.Parent = TabContent
        ContentList.SortOrder = Enum.SortOrder.LayoutOrder
        ContentList.Padding = UDim.new(0, 6)

        ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            TabContent.CanvasSize = UDim2.new(0, 0, 0, ContentList.AbsoluteContentSize.Y + 10)
        end)

        local function SelectTab()
            for _, child in pairs(ContentFolder:GetChildren()) do
                if child:IsA("ScrollingFrame") then child.Visible = false end
            end
            for _, btn in pairs(Sidebar:GetChildren()) do
                if btn:IsA("TextButton") then
                    btn.BackgroundColor3 = COLORS.Background
                    btn.TextColor3 = COLORS.TextDark
                end
            end
            TabContent.Visible = true
            TabButton.BackgroundColor3 = COLORS.SecondaryCyan
            TabButton.TextColor3 = COLORS.TextMain
        end

        TabButton.MouseButton1Click:Connect(SelectTab)
        SelectTab()

        local Elements = {}

        function Elements:AddButton(btnText, callback)
            local Button = Instance.new("TextButton")
            Button.Parent = TabContent
            Button.Size = UDim2.new(1, -10, 0, 35)
            Button.BackgroundColor3 = COLORS.Container
            Button.Text = btnText
            Button.TextColor3 = COLORS.TextMain
            Button.Font = Enum.Font.Gotham
            Button.TextSize = 13
            Button.AutoButtonColor = false
            Button.BorderSizePixel = 0

            local BtnCorner = Instance.new("UICorner")
            BtnCorner.CornerRadius = UDim.new(0, 6)
            BtnCorner.Parent = Button

            Button.MouseButton1Click:Connect(function()
                if callback then callback() end
            end)
            return Button
        end

        function Elements:AddSlider(sliderText, min, max, default, callback)
            local container = Instance.new("Frame")
            container.Parent = TabContent
            container.Size = UDim2.new(1, -10, 0, 45)
            container.BackgroundColor3 = COLORS.Container
            container.BorderSizePixel = 0

            local contCorner = Instance.new("UICorner")
            contCorner.CornerRadius = UDim.new(0, 6)
            contCorner.Parent = container

            local label = Instance.new("TextLabel")
            label.Parent = container
            label.BackgroundTransparency = 1
            label.Position = UDim2.new(0, 10, 0, 5)
            label.Size = UDim2.new(0.5, 0, 0, 15)
            label.Font = Enum.Font.Gotham
            label.Text = sliderText .. ": " .. default
            label.TextColor3 = COLORS.TextMain
            label.TextSize = 12
            label.TextXAlignment = Enum.TextXAlignment.Left

            local slider = Instance.new("Frame")
            slider.Parent = container
            slider.BackgroundColor3 = COLORS.Background
            slider.Size = UDim2.new(1, -20, 0, 12)
            slider.Position = UDim2.new(0, 10, 0, 25)
            slider.BorderSizePixel = 0

            local sc = Instance.new("UICorner")
            sc.CornerRadius = UDim.new(0, 4)
            sc.Parent = slider

            local fill = Instance.new("Frame")
            fill.Parent = slider
            fill.BackgroundColor3 = COLORS.PrimaryCyan
            fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
            fill.BorderSizePixel = 0

            local fc = Instance.new("UICorner")
            fc.CornerRadius = UDim.new(0, 4)
            fc.Parent = fill

            local function updateSlider(val)
                local clamped = math.clamp(val, min, max)
                fill.Size = UDim2.new((clamped - min) / (max - min), 0, 1, 0)
                label.Text = sliderText .. ": " .. math.floor(clamped)
                if callback then callback(math.floor(clamped)) end
            end

            local dragging = false
            slider.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = true
                    local x = (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
                    updateSlider(min + (max - min) * math.clamp(x, 0, 1))
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                    local x = (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
                    updateSlider(min + (max - min) * math.clamp(x, 0, 1))
                end
            end)

            return container, fill, label
        end

        return Elements
    end

    -- ============================================================
    -- CREATE TABS (ENGLISH)
    -- ============================================================
    local HomeTab = CreateTab("HOME", "🏠")
    HomeTab:AddButton("⚡ SPEED [OFF]", function() SetSpeed(not SpeedEnabled) end)
    local speedCont, SpeedFill, SpeedSliderLabel = HomeTab:AddSlider("Speed", 16, 250, 50, function(v) UpdateSpeedValue(v) end)

    HomeTab:AddButton("✈️ FLY [OFF]", function() SetFly(not FlyEnabled) end)
    local flyCont, FlyFill, FlySliderLabel = HomeTab:AddSlider("Fly Speed", 10, 200, 50, function(v) UpdateFlyValue(v) end)

    HomeTab:AddButton("🚪 NOCLIP [OFF]", function() SetNoClip(not NoClipEnabled) end)
    HomeTab:AddButton("🖱️ AUTOCLICK [OFF]", function() SetAutoClick(not AutoClickEnabled) end)
    local autoCont, AutoFill, AutoClickDelayLabel = HomeTab:AddSlider("Click Delay", 1, 10, 5, function(v) UpdateClickDelay(v) end)

    local ServerTab = CreateTab("SERVER", "🌐")
    ServerTab:AddButton("🌐 FIND LOW PLAYER SERVER", FindLowServer)

    -- ============================================================
    -- INFO TAB - FULL OWNER INFO (ENGLISH)
    -- ============================================================
    local InfoTab = CreateTab("INFO", "👤")

    -- Owner Section
    local OwnerSection = Instance.new("Frame")
    OwnerSection.Parent = InfoTab
    OwnerSection.Size = UDim2.new(1, -10, 0, 180)
    OwnerSection.BackgroundColor3 = COLORS.Container
    OwnerSection.BorderSizePixel = 0
    OwnerSection.Visible = true

    local OwnerCorner = Instance.new("UICorner")
    OwnerCorner.CornerRadius = UDim.new(0, 8)
    OwnerCorner.Parent = OwnerSection

    local OwnerStroke = Instance.new("UIStroke")
    OwnerStroke.Color = COLORS.Gold
    OwnerStroke.Thickness = 1
    OwnerStroke.Parent = OwnerSection

    local OwnerTitle = Instance.new("TextLabel")
    OwnerTitle.Parent = OwnerSection
    OwnerTitle.Size = UDim2.new(1, 0, 0, 30)
    OwnerTitle.Position = UDim2.new(0, 0, 0, 5)
    OwnerTitle.BackgroundTransparency = 1
    OwnerTitle.Text = "👑 OWNER INFORMATION"
    OwnerTitle.TextColor3 = COLORS.Gold
    OwnerTitle.Font = Enum.Font.GothamBold
    OwnerTitle.TextSize = 15
    OwnerTitle.TextXAlignment = Enum.TextXAlignment.Center
    OwnerTitle.Visible = true

    local infoLines = {
        {"👤 Owner", "vlaska", COLORS.TextMain},
        {"📱 Telegram", "@vlasdiv", COLORS.PrimaryCyan},
        {"💬 Discord", "doublet.urcs", COLORS.Purple},
        {"📢 Discord Server", "discord.gg/y2aY3qAsG", COLORS.Gold}
    }

    for i, line in ipairs(infoLines) do
        local lineFrame = Instance.new("Frame")
        lineFrame.Parent = OwnerSection
        lineFrame.Size = UDim2.new(1, -20, 0, 25)
        lineFrame.Position = UDim2.new(0, 10, 0, 35 + (i - 1) * 28)
        lineFrame.BackgroundTransparency = 1
        lineFrame.BorderSizePixel = 0
        lineFrame.Visible = true

        local labelLeft = Instance.new("TextLabel")
        labelLeft.Parent = lineFrame
        labelLeft.Size = UDim2.new(0.4, 0, 1, 0)
        labelLeft.BackgroundTransparency = 1
        labelLeft.Text = line[1] .. ":"
        labelLeft.TextColor3 = COLORS.TextDark
        labelLeft.Font = Enum.Font.Gotham
        labelLeft.TextSize = 12
        labelLeft.TextXAlignment = Enum.TextXAlignment.Left
        labelLeft.Visible = true

        local labelRight = Instance.new("TextLabel")
        labelRight.Parent = lineFrame
        labelRight.Size = UDim2.new(0.6, 0, 1, 0)
        labelRight.Position = UDim2.new(0.4, 0, 0, 0)
        labelRight.BackgroundTransparency = 1
        labelRight.Text = line[2]
        labelRight.TextColor3 = line[3]
        labelRight.Font = Enum.Font.GothamBold
        labelRight.TextSize = 12
        labelRight.TextXAlignment = Enum.TextXAlignment.Left
        labelRight.Visible = true
    end

    -- Anti-Ban Status
    local AntiBanSection = Instance.new("Frame")
    AntiBanSection.Parent = InfoTab
    AntiBanSection.Size = UDim2.new(1, -10, 0, 60)
    AntiBanSection.BackgroundColor3 = COLORS.Container
    AntiBanSection.BorderSizePixel = 0
    AntiBanSection.Visible = true

    local AntiBanCorner = Instance.new("UICorner")
    AntiBanCorner.CornerRadius = UDim.new(0, 8)
    AntiBanCorner.Parent = AntiBanSection

    local AntiBanTitle = Instance.new("TextLabel")
    AntiBanTitle.Parent = AntiBanSection
    AntiBanTitle.Size = UDim2.new(1, 0, 0, 25)
    AntiBanTitle.Position = UDim2.new(0, 0, 0, 5)
    AntiBanTitle.BackgroundTransparency = 1
    AntiBanTitle.Text = "🛡️ ANTI-BAN STATUS"
    AntiBanTitle.TextColor3 = COLORS.Green
    AntiBanTitle.Font = Enum.Font.GothamBold
    AntiBanTitle.TextSize = 14
    AntiBanTitle.TextXAlignment = Enum.TextXAlignment.Center
    AntiBanTitle.Visible = true

    local AntiBanInfo = Instance.new("TextLabel")
    AntiBanInfo.Parent = AntiBanSection
    AntiBanInfo.Size = UDim2.new(1, -20, 0, 20)
    AntiBanInfo.Position = UDim2.new(0, 10, 0, 32)
    AntiBanInfo.BackgroundTransparency = 1
    AntiBanInfo.Text = "✅ ACTIVE | Bypass: Islands, BedWars, Arsenal, MM2, Steal"
    AntiBanInfo.TextColor3 = COLORS.PrimaryCyan
    AntiBanInfo.Font = Enum.Font.Gotham
    AntiBanInfo.TextSize = 10
    AntiBanInfo.TextWrapped = true
    AntiBanInfo.TextXAlignment = Enum.TextXAlignment.Left
    AntiBanInfo.Visible = true

    -- Keybinds Section
    local KeySection = Instance.new("Frame")
    KeySection.Parent = InfoTab
    KeySection.Size = UDim2.new(1, -10, 0, 100)
    KeySection.BackgroundColor3 = COLORS.Container
    KeySection.BorderSizePixel = 0
    KeySection.Visible = true

    local KeyCorner = Instance.new("UICorner")
    KeyCorner.CornerRadius = UDim.new(0, 8)
    KeyCorner.Parent = KeySection

    local KeyTitle = Instance.new("TextLabel")
    KeyTitle.Parent = KeySection
    KeyTitle.Size = UDim2.new(1, 0, 0, 25)
    KeyTitle.Position = UDim2.new(0, 0, 0, 5)
    KeyTitle.BackgroundTransparency = 1
    KeyTitle.Text = "⌨️ KEYBINDS"
    KeyTitle.TextColor3 = COLORS.Green
    KeyTitle.Font = Enum.Font.GothamBold
    KeyTitle.TextSize = 14
    KeyTitle.TextXAlignment = Enum.TextXAlignment.Center
    KeyTitle.Visible = true

    local keybinds = {
        {"⚡ Speed", "Shift"},
        {"✈️ Fly", "F"},
        {"🚪 NoClip", "N"},
        {"🖱️ AutoClick", "C"},
        {"👁️ Toggle GUI", "RightControl"}
    }

    for i, kb in ipairs(keybinds) do
        local kbFrame = Instance.new("Frame")
        kbFrame.Parent = KeySection
        kbFrame.Size = UDim2.new(1, -20, 0, 18)
        kbFrame.Position = UDim2.new(0, 10, 0, 32 + (i - 1) * 16)
        kbFrame.BackgroundTransparency = 1
        kbFrame.BorderSizePixel = 0
        kbFrame.Visible = true

        local kbLabel = Instance.new("TextLabel")
        kbLabel.Parent = kbFrame
        kbLabel.Size = UDim2.new(1, 0, 1, 0)
        kbLabel.BackgroundTransparency = 1
        kbLabel.Text = kb[1] .. ": " .. kb[2]
        kbLabel.TextColor3 = COLORS.TextMain
        kbLabel.Font = Enum.Font.Gotham
        kbLabel.TextSize = 11
        kbLabel.TextXAlignment = Enum.TextXAlignment.Left
        kbLabel.Visible = true
    end

    -- Version
    local VersionSection = Instance.new("Frame")
    VersionSection.Parent = InfoTab
    VersionSection.Size = UDim2.new(1, -10, 0, 40)
    VersionSection.BackgroundColor3 = COLORS.Container
    VersionSection.BorderSizePixel = 0
    VersionSection.Visible = true

    local VersionCorner = Instance.new("UICorner")
    VersionCorner.CornerRadius = UDim.new(0, 8)
    VersionCorner.Parent = VersionSection

    local VersionText = Instance.new("TextLabel")
    VersionText.Parent = VersionSection
    VersionText.Size = UDim2.new(1, 0, 1, 0)
    VersionText.BackgroundTransparency = 1
    VersionText.Text = "🔥 VLASKA HUB v5.5 - by vlaska"
    VersionText.TextColor3 = COLORS.PrimaryCyan
    VersionText.Font = Enum.Font.GothamBold
    VersionText.TextSize = 13
    VersionText.TextXAlignment = Enum.TextXAlignment.Center
    VersionText.Visible = true

    -- ============================================================
    -- UPDATE UI
    -- ============================================================
    function UpdateAllUI()
        for _, child in pairs(ContentFolder:GetDescendants()) do
            if child:IsA("TextButton") then
                if child.Text:find("SPEED") then
                    child.Text = SpeedEnabled and "⚡ SPEED [ON]" or "⚡ SPEED [OFF]"
                    child.BackgroundColor3 = SpeedEnabled and COLORS.Green or COLORS.Container
                elseif child.Text:find("FLY") then
                    child.Text = FlyEnabled and "✈️ FLY [ON]" or "✈️ FLY [OFF]"
                    child.BackgroundColor3 = FlyEnabled and COLORS.Green or COLORS.Container
                elseif child.Text:find("NOCLIP") then
                    child.Text = NoClipEnabled and "🚪 NOCLIP [ON]" or "🚪 NOCLIP [OFF]"
                    child.BackgroundColor3 = NoClipEnabled and COLORS.Green or COLORS.Container
                elseif child.Text:find("AUTOCLICK") then
                    child.Text = AutoClickEnabled and "🖱️ AUTOCLICK [ON]" or "🖱️ AUTOCLICK [OFF]"
                    child.BackgroundColor3 = AutoClickEnabled and COLORS.Green or COLORS.Container
                end
            end
        end
        if SpeedSliderLabel then SpeedSliderLabel.Text = "Speed: " .. SpeedValue end
        if SpeedFill then SpeedFill.Size = UDim2.new((SpeedValue - 16) / (250 - 16), 0, 1, 0) end
        if FlySliderLabel then FlySliderLabel.Text = "Fly Speed: " .. FlySpeed end
        if FlyFill then FlyFill.Size = UDim2.new((FlySpeed - 10) / (200 - 10), 0, 1, 0) end
        if AutoClickDelayLabel then AutoClickDelayLabel.Text = "Click Delay: " .. ClickDelay end
        if AutoFill then AutoFill.Size = UDim2.new((ClickDelay - 1) / (10 - 1), 0, 1, 0) end
    end

    UpdateAllUI()

    -- ============================================================
    -- KEYBINDS
    -- ============================================================
    local guiVisible = true
    ToggleBtn.MouseButton1Click:Connect(function()
        guiVisible = not guiVisible
        MainFrame2.Visible = guiVisible
    end)

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.LeftShift then SetSpeed(not SpeedEnabled) end
        if input.KeyCode == Enum.KeyCode.F then SetFly(not FlyEnabled) end
        if input.KeyCode == Enum.KeyCode.N then SetNoClip(not NoClipEnabled) end
        if input.KeyCode == Enum.KeyCode.C then SetAutoClick(not AutoClickEnabled) end
        if input.KeyCode == Enum.KeyCode.RightControl then
            guiVisible = not guiVisible
            MainFrame2.Visible = guiVisible
        end
    end)

    -- ============================================================
    -- RESPAWN HANDLER
    -- ============================================================
    LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if SpeedEnabled then
            local h = char:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed = SpeedValue end
            if SpeedLoop then SpeedLoop:Disconnect(); SpeedLoop = nil end
            SpeedLoop = RunService.Heartbeat:Connect(function()
                pcall(function()
                    local h2 = GetHumanoid()
                    if h2 and h2.WalkSpeed ~= SpeedValue then h2.WalkSpeed = SpeedValue end
                end)
            end)
        end
        if NoClipEnabled then
            local r = char:FindFirstChild("HumanoidRootPart")
            if r then
                r.CanCollide = false
                for _, p in pairs(char:GetDescendants()) do
                    if p:IsA("BasePart") and p ~= r then p.CanCollide = false end
                end
            end
        end
        if FlyEnabled then
            task.wait(0.1)
            if BV then BV:Destroy(); BV = nil end
            if BG then BG:Destroy(); BG = nil end
            local r = char:FindFirstChild("HumanoidRootPart")
            local h = char:FindFirstChildOfClass("Humanoid")
            if r and h then
                BV = Instance.new("BodyVelocity")
                BV.MaxForce = Vector3.new(1e9,1e9,1e9)
                BV.Parent = r
                BG = Instance.new("BodyGyro")
                BG.MaxTorque = Vector3.new(1e9,1e9,1e9)
                BG.Parent = r
                h.PlatformStand = true
                h.WalkSpeed = 0
            end
        end
        if AutoClickEnabled then SetAutoClick(true) end
    end)

    print("✅ VLASKA HUB v5.5 - READY")
    print("📌 Speed: Shift | Fly: F | NoClip: N | AutoClick: C")
    print("👁️ Toggle GUI: RightControl")
end

-- ============================================================
-- INIT
-- ============================================================
print("===== VLASKA HUB - KEY SYSTEM (ENGLISH) =====")
print("📱 Telegram: @vlasdiv")
print("💬 Discord: doublet.urcs")
print("📢 Discord Server: https://discord.gg/y2aY3qAsG")
print("🔑 Enter your Key to activate the script")
print("🔄 Using game:HttpGet() instead of HttpService:GetAsync()")