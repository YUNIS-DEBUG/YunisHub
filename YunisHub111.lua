-- Yunis Hub v1.1.1 | Flick Cheat
-- Fixed Aimbot + Updated Info
-- Support: Mobile + PC

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- ============================================
-- GUI SETUP
-- ============================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "YunisHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

-- Colors
local accentColor = Color3.fromRGB(160, 0, 255)
local darkBG = Color3.fromRGB(20, 20, 25)
local darkerBG = Color3.fromRGB(15, 15, 18)
local tabBG = Color3.fromRGB(30, 30, 38)
local onColor = Color3.fromRGB(0, 200, 0)
local offColor = Color3.fromRGB(200, 0, 0)
local textColor = Color3.fromRGB(255, 255, 255)

-- ============================================
-- ESP / AIMBOT STORAGE
-- ============================================

local espFolder = Instance.new("Folder")
espFolder.Name = "YunisESP"
espFolder.Parent = game:GetService("CoreGui")

local espStates = {
    ESP = false,
    BoxESP = false,
    SkeletonESP = false,
    Highlights = false,
    Box3DESP = false,
    Tracer = false,
    RainbowESP = false
}

local aimbotSettings = {
    Enabled = false,
    FOVRadius = 150,
    ShowFOV = false,
    WallCheck = false
}

local drawingObjects = {}
local espConnections = {}
local rainbowHue = 0
local currentRainbowColor = accentColor
local toggleBtnRef = nil
local toggleStrokeRef = nil
local aimbotActive = false

-- FOV Circle
local fovCircle = Drawing.new("Circle")
fovCircle.Color = accentColor
fovCircle.Thickness = 1.5
fovCircle.NumSides = 64
fovCircle.Radius = aimbotSettings.FOVRadius
fovCircle.Filled = false
fovCircle.Visible = false
fovCircle.Transparency = 1

-- ============================================
-- MAIN FRAME
-- ============================================

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 360, 0, 310)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -155)
MainFrame.BackgroundColor3 = darkBG
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = MainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = accentColor
mainStroke.Thickness = 2.5
mainStroke.Parent = MainFrame

-- ============================================
-- HEADER
-- ============================================

local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, 0, 0, 40)
HeaderFrame.Position = UDim2.new(0, 0, 0, 0)
HeaderFrame.BackgroundTransparency = 1
HeaderFrame.Parent = MainFrame

local LeftLine = Instance.new("Frame")
LeftLine.Size = UDim2.new(0, 70, 0, 2)
LeftLine.Position = UDim2.new(0, 20, 0.5, 0)
LeftLine.BackgroundColor3 = accentColor
LeftLine.BorderSizePixel = 0
LeftLine.Parent = HeaderFrame

local RightLine = Instance.new("Frame")
RightLine.Size = UDim2.new(0, 70, 0, 2)
RightLine.Position = UDim2.new(1, -90, 0.5, 0)
RightLine.BackgroundColor3 = accentColor
RightLine.BorderSizePixel = 0
RightLine.Parent = HeaderFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 1, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Yunis hub"
TitleLabel.TextColor3 = accentColor
TitleLabel.TextSize = 22
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Parent = HeaderFrame

-- ============================================
-- TAB BAR
-- ============================================

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -20, 0, 32)
TabBar.Position = UDim2.new(0, 10, 0, 42)
TabBar.BackgroundColor3 = tabBG
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame

local tabBarCorner = Instance.new("UICorner")
tabBarCorner.CornerRadius = UDim.new(0, 6)
tabBarCorner.Parent = TabBar

local tabBarStroke = Instance.new("UIStroke")
tabBarStroke.Color = accentColor
tabBarStroke.Thickness = 1.5
tabBarStroke.Parent = TabBar

local tabNames = {"Info", "Visuals", "Aimbot", "UI"}
local tabButtons = {}
local tabPages = {}
local tabDividers = {}

for i, name in ipairs(tabNames) do
    if i > 1 then
        local div = Instance.new("Frame")
        div.Size = UDim2.new(0, 1, 0.65, 0)
        div.Position = UDim2.new(0.25 * (i - 1), 0, 0.175, 0)
        div.BackgroundColor3 = accentColor
        div.BorderSizePixel = 0
        div.Name = "Div" .. i
        div.Parent = TabBar
        table.insert(tabDividers, div)
    end

    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(0.25, 0, 1, 0)
    btn.Position = UDim2.new(0.25 * (i - 1), 0, 0, 0)
    btn.BackgroundTransparency = 1
    btn.Text = name
    btn.TextColor3 = (i == 1) and accentColor or Color3.fromRGB(180, 180, 180)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.Parent = TabBar
    tabButtons[name] = btn
end

-- ============================================
-- CONTENT AREA
-- ============================================

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -20, 1, -108)
ContentArea.Position = UDim2.new(0, 10, 0, 78)
ContentArea.BackgroundColor3 = darkerBG
ContentArea.BorderSizePixel = 0
ContentArea.Parent = MainFrame

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 8)
contentCorner.Parent = ContentArea

local contentStroke = Instance.new("UIStroke")
contentStroke.Color = accentColor
contentStroke.Thickness = 1.5
contentStroke.Parent = ContentArea

-- ============================================
-- CLOSE BUTTON
-- ============================================

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 60, 0, 22)
CloseBtn.Position = UDim2.new(1, -70, 1, -28)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "Close"
CloseBtn.TextColor3 = accentColor
CloseBtn.TextSize = 13
CloseBtn.Font = Enum.Font.GothamSemibold
CloseBtn.Parent = MainFrame

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- ============================================
-- HELPERS
-- ============================================

local function createToggleBtn(parent, labelText, default, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 32)
    row.BackgroundTransparency = 1
    row.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = accentColor
    label.TextSize = 14
    label.Font = Enum.Font.GothamSemibold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 80, 0, 26)
    toggleBtn.Position = UDim2.new(1, -85, 0.5, -13)
    toggleBtn.BackgroundColor3 = darkerBG
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Text = default and "ON" or "OFF"
    toggleBtn.TextColor3 = default and onColor or offColor
    toggleBtn.TextSize = 13
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Parent = row

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = toggleBtn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = default and onColor or offColor
    btnStroke.Thickness = 2
    btnStroke.Parent = toggleBtn

    local state = default or false

    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        toggleBtn.Text = state and "ON" or "OFF"
        toggleBtn.TextColor3 = state and onColor or offColor
        btnStroke.Color = state and onColor or offColor
        if callback then callback(state) end
    end)

    return row
end

local function createSlider(parent, labelText, min, max, default, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 50)
    row.BackgroundTransparency = 1
    row.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 0, 18)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText .. ": " .. default
    label.TextColor3 = accentColor
    label.TextSize = 13
    label.Font = Enum.Font.GothamSemibold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local sliderBG = Instance.new("Frame")
    sliderBG.Size = UDim2.new(1, -20, 0, 14)
    sliderBG.Position = UDim2.new(0, 10, 0, 24)
    sliderBG.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    sliderBG.BorderSizePixel = 0
    sliderBG.Parent = row

    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(0, 7)
    sliderCorner.Parent = sliderBG

    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = accentColor
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderBG

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 7)
    fillCorner.Parent = sliderFill

    local sliderBtn = Instance.new("TextButton")
    sliderBtn.Size = UDim2.new(1, 0, 1, 0)
    sliderBtn.BackgroundTransparency = 1
    sliderBtn.Text = ""
    sliderBtn.Parent = sliderBG

    local sliding = false

    local function updateSlider(input)
        local relX = math.clamp((input.Position.X - sliderBG.AbsolutePosition.X) / sliderBG.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + (max - min) * relX)
        sliderFill.Size = UDim2.new(relX, 0, 1, 0)
        label.Text = labelText .. ": " .. value
        if callback then callback(value) end
    end

    sliderBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = true
            updateSlider(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if sliding and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            updateSlider(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = false
        end
    end)

    return row
end

local function createSeparator(parent)
    local sep = Instance.new("Frame")
    sep.Size = UDim2.new(1, 0, 0, 1)
    sep.BackgroundColor3 = accentColor
    sep.BorderSizePixel = 0
    sep.Parent = parent
    return sep
end

-- ============================================
-- INFO PAGE
-- ============================================

local InfoPage = Instance.new("Frame")
InfoPage.Name = "InfoPage"
InfoPage.Size = UDim2.new(1, 0, 1, 0)
InfoPage.BackgroundTransparency = 1
InfoPage.Visible = true
InfoPage.Parent = ContentArea
tabPages["Info"] = InfoPage

local infoText1 = Instance.new("TextLabel")
infoText1.Size = UDim2.new(1, 0, 0, 35)
infoText1.Position = UDim2.new(0, 0, 0, 15)
infoText1.BackgroundTransparency = 1
infoText1.Text = "создатель Чита Yunis!"
infoText1.TextColor3 = accentColor
infoText1.TextSize = 18
infoText1.Font = Enum.Font.GothamBold
infoText1.Parent = InfoPage

local infoVersion = Instance.new("TextLabel")
infoVersion.Size = UDim2.new(1, 0, 0, 20)
infoVersion.Position = UDim2.new(0, 0, 0, 60)
infoVersion.BackgroundTransparency = 1
infoVersion.Text = "Version: 1.1"
infoVersion.TextColor3 = textColor
infoVersion.TextSize = 14
infoVersion.Font = Enum.Font.GothamSemibold
infoVersion.Parent = InfoPage

local infoStatus = Instance.new("TextLabel")
infoStatus.Size = UDim2.new(1, 0, 0, 20)
infoStatus.Position = UDim2.new(0, 0, 0, 80)
infoStatus.BackgroundTransparency = 1
infoStatus.Text = "Status: Undetected"
infoStatus.TextColor3 = textColor
infoStatus.TextSize = 14
infoStatus.Font = Enum.Font.GothamSemibold
infoStatus.Parent = InfoPage

-- ============================================
-- VISUALS PAGE
-- ============================================

local VisualsPage = Instance.new("ScrollingFrame")
VisualsPage.Name = "VisualsPage"
VisualsPage.Size = UDim2.new(1, 0, 1, 0)
VisualsPage.BackgroundTransparency = 1
VisualsPage.Visible = false
VisualsPage.BorderSizePixel = 0
VisualsPage.ScrollBarThickness = 3
VisualsPage.ScrollBarImageColor3 = accentColor
VisualsPage.CanvasSize = UDim2.new(0, 0, 0, 0)
VisualsPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
VisualsPage.Parent = ContentArea
tabPages["Visuals"] = VisualsPage

local visualLayout = Instance.new("UIListLayout")
visualLayout.Padding = UDim.new(0, 3)
visualLayout.Parent = VisualsPage

local visualPadding = Instance.new("UIPadding")
visualPadding.PaddingTop = UDim.new(0, 5)
visualPadding.PaddingLeft = UDim.new(0, 10)
visualPadding.PaddingRight = UDim.new(0, 10)
visualPadding.Parent = VisualsPage

local function espToggle(name, key)
    createToggleBtn(VisualsPage, name, false, function(state)
        espStates[key] = state
        updateAllESP()
    end)
end

espToggle("ESP", "ESP")
espToggle("BoxESP", "BoxESP")
espToggle("SkeletonESP", "SkeletonESP")
espToggle("Highlights", "Highlights")
espToggle("3D Box ESP", "Box3DESP")
espToggle("Tracer", "Tracer")

local visSep = createSeparator(VisualsPage)

createToggleBtn(VisualsPage, "Rainbow ESP", false, function(state)
    espStates.RainbowESP = state
end)

-- ============================================
-- AIMBOT PAGE
-- ============================================

local AimbotPage = Instance.new("ScrollingFrame")
AimbotPage.Name = "AimbotPage"
AimbotPage.Size = UDim2.new(1, 0, 1, 0)
AimbotPage.BackgroundTransparency = 1
AimbotPage.Visible = false
AimbotPage.BorderSizePixel = 0
AimbotPage.ScrollBarThickness = 3
AimbotPage.ScrollBarImageColor3 = accentColor
AimbotPage.CanvasSize = UDim2.new(0, 0, 0, 0)
AimbotPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
AimbotPage.Parent = ContentArea
tabPages["Aimbot"] = AimbotPage

local aimbotLayout = Instance.new("UIListLayout")
aimbotLayout.Padding = UDim.new(0, 3)
aimbotLayout.Parent = AimbotPage

local aimbotPadding = Instance.new("UIPadding")
aimbotPadding.PaddingTop = UDim.new(0, 5)
aimbotPadding.PaddingLeft = UDim.new(0, 10)
aimbotPadding.PaddingRight = UDim.new(0, 10)
aimbotPadding.Parent = AimbotPage

createToggleBtn(AimbotPage, "Aimbot", false, function(state)
    aimbotSettings.Enabled = state
end)

createToggleBtn(AimbotPage, "Wall Check", false, function(state)
    aimbotSettings.WallCheck = state
end)

createToggleBtn(AimbotPage, "FOV Circle", false, function(state)
    aimbotSettings.ShowFOV = state
    fovCircle.Visible = state
end)

local aimSep = createSeparator(AimbotPage)

createSlider(AimbotPage, "FOV Radius", 30, 400, 150, function(value)
    aimbotSettings.FOVRadius = value
    fovCircle.Radius = value
end)

-- Подсказка для мобилок
local aimHint = Instance.new("TextLabel")
aimHint.Size = UDim2.new(1, 0, 0, 35)
aimHint.BackgroundTransparency = 1
aimHint.Text = "PC: hold RMB | Mobile: auto"
aimHint.TextColor3 = Color3.fromRGB(120, 120, 140)
aimHint.TextSize = 11
aimHint.Font = Enum.Font.Gotham
aimHint.Parent = AimbotPage

-- ============================================
-- UI PAGE
-- ============================================

local UIPage = Instance.new("ScrollingFrame")
UIPage.Name = "UIPage"
UIPage.Size = UDim2.new(1, 0, 1, 0)
UIPage.BackgroundTransparency = 1
UIPage.Visible = false
UIPage.BorderSizePixel = 0
UIPage.ScrollBarThickness = 3
UIPage.ScrollBarImageColor3 = accentColor
UIPage.CanvasSize = UDim2.new(0, 0, 0, 0)
UIPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
UIPage.Parent = ContentArea
tabPages["UI"] = UIPage

local uiLayout = Instance.new("UIListLayout")
uiLayout.Padding = UDim.new(0, 4)
uiLayout.Parent = UIPage

local uiPadding = Instance.new("UIPadding")
uiPadding.PaddingTop = UDim.new(0, 5)
uiPadding.PaddingLeft = UDim.new(0, 10)
uiPadding.PaddingRight = UDim.new(0, 10)
uiPadding.Parent = UIPage

local uiTitle = Instance.new("TextLabel")
uiTitle.Size = UDim2.new(1, 0, 0, 25)
uiTitle.BackgroundTransparency = 1
uiTitle.Text = "Theme Color"
uiTitle.TextColor3 = textColor
uiTitle.TextSize = 15
uiTitle.Font = Enum.Font.GothamBold
uiTitle.Parent = UIPage

local colorPresets = {
    {"Purple", Color3.fromRGB(160, 0, 255)},
    {"Red", Color3.fromRGB(220, 0, 0)},
    {"Blue", Color3.fromRGB(0, 100, 255)},
    {"Green", Color3.fromRGB(0, 200, 80)},
    {"Pink", Color3.fromRGB(255, 0, 170)},
    {"Orange", Color3.fromRGB(255, 140, 0)},
    {"Cyan", Color3.fromRGB(0, 220, 240)},
    {"White", Color3.fromRGB(220, 220, 220)},
    {"Yellow", Color3.fromRGB(240, 230, 0)}
}

local function applyThemeColor(newColor)
    accentColor = newColor
    TitleLabel.TextColor3 = newColor
    LeftLine.BackgroundColor3 = newColor
    RightLine.BackgroundColor3 = newColor
    mainStroke.Color = newColor
    tabBarStroke.Color = newColor
    contentStroke.Color = newColor
    CloseBtn.TextColor3 = newColor
    infoText1.TextColor3 = newColor
    fovCircle.Color = newColor
    visSep.BackgroundColor3 = newColor
    aimSep.BackgroundColor3 = newColor

    for _, div in pairs(tabDividers) do
        div.BackgroundColor3 = newColor
    end

    for name, btn in pairs(tabButtons) do
        if tabPages[name] and tabPages[name].Visible then
            btn.TextColor3 = newColor
        end
    end

    for _, page in pairs({VisualsPage, AimbotPage}) do
        for _, child in pairs(page:GetChildren()) do
            if child:IsA("Frame") then
                local lbl = child:FindFirstChildWhichIsA("TextLabel")
                if lbl and lbl.TextColor3 ~= onColor and lbl.TextColor3 ~= offColor and lbl.TextColor3 ~= Color3.fromRGB(120, 120, 140) then
                    lbl.TextColor3 = newColor
                end
            end
        end
    end

    if toggleBtnRef then
        toggleBtnRef.BackgroundColor3 = newColor
    end
    if toggleStrokeRef then
        toggleStrokeRef.Color = newColor
    end
end

for _, preset in ipairs(colorPresets) do
    local colorRow = Instance.new("Frame")
    colorRow.Size = UDim2.new(1, 0, 0, 30)
    colorRow.BackgroundColor3 = tabBG
    colorRow.BorderSizePixel = 0
    colorRow.Parent = UIPage

    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 6)
    rowCorner.Parent = colorRow

    local colorDot = Instance.new("Frame")
    colorDot.Size = UDim2.new(0, 18, 0, 18)
    colorDot.Position = UDim2.new(0, 8, 0.5, -9)
    colorDot.BackgroundColor3 = preset[2]
    colorDot.BorderSizePixel = 0
    colorDot.Parent = colorRow

    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = colorDot

    local colorName = Instance.new("TextLabel")
    colorName.Size = UDim2.new(1, -40, 1, 0)
    colorName.Position = UDim2.new(0, 34, 0, 0)
    colorName.BackgroundTransparency = 1
    colorName.Text = preset[1]
    colorName.TextColor3 = textColor
    colorName.TextSize = 12
    colorName.Font = Enum.Font.Gotham
    colorName.TextXAlignment = Enum.TextXAlignment.Left
    colorName.Parent = colorRow

    local colorBtn = Instance.new("TextButton")
    colorBtn.Size = UDim2.new(1, 0, 1, 0)
    colorBtn.BackgroundTransparency = 1
    colorBtn.Text = ""
    colorBtn.Parent = colorRow

    colorBtn.MouseButton1Click:Connect(function()
        applyThemeColor(preset[2])
    end)
end

-- ============================================
-- TAB SWITCHING
-- ============================================

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function()
        for n, b in pairs(tabButtons) do
            b.TextColor3 = Color3.fromRGB(180, 180, 180)
            if tabPages[n] then
                tabPages[n].Visible = false
            end
        end
        btn.TextColor3 = accentColor
        if tabPages[name] then
            tabPages[name].Visible = true
        end
    end)
end

-- ============================================
-- ESP FUNCTIONS
-- ============================================

local function clearAllESP()
    for _, v in pairs(espFolder:GetChildren()) do
        v:Destroy()
    end
    for _, d in pairs(drawingObjects) do
        pcall(function() d:Remove() end)
    end
    drawingObjects = {}
    for _, c in pairs(espConnections) do
        pcall(function() c:Disconnect() end)
    end
    espConnections = {}
end

local function getESPColor()
    if espStates.RainbowESP then
        return currentRainbowColor
    end
    return accentColor
end

-- Name ESP
local function createNameESP(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end

    local bb = Instance.new("BillboardGui")
    bb.Name = "ESP_" .. player.Name
    bb.Adornee = head
    bb.Size = UDim2.new(0, 200, 0, 50)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.AlwaysOnTop = true
    bb.Parent = espFolder

    local nameL = Instance.new("TextLabel")
    nameL.Size = UDim2.new(1, 0, 0.5, 0)
    nameL.BackgroundTransparency = 1
    nameL.Text = player.Name
    nameL.TextColor3 = getESPColor()
    nameL.TextSize = 14
    nameL.Font = Enum.Font.GothamBold
    nameL.TextStrokeTransparency = 0.5
    nameL.Parent = bb

    local distL = Instance.new("TextLabel")
    distL.Size = UDim2.new(1, 0, 0.5, 0)
    distL.Position = UDim2.new(0, 0, 0.5, 0)
    distL.BackgroundTransparency = 1
    distL.TextColor3 = Color3.fromRGB(200, 200, 200)
    distL.TextSize = 11
    distL.Font = Enum.Font.Gotham
    distL.TextStrokeTransparency = 0.5
    distL.Parent = bb

    local conn = RunService.RenderStepped:Connect(function()
        if not bb.Parent or not head.Parent then
            return
        end
        local myChar = LocalPlayer.Character
        if myChar and myChar:FindFirstChild("HumanoidRootPart") then
            local dist = math.floor((myChar.HumanoidRootPart.Position - head.Position).Magnitude)
            distL.Text = "[" .. dist .. "m]"
        end
        nameL.TextColor3 = getESPColor()
    end)
    table.insert(espConnections, conn)
end

-- Box ESP
local function createBoxESP(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local bb = Instance.new("BillboardGui")
    bb.Name = "BoxESP_" .. player.Name
    bb.Adornee = hrp
    bb.Size = UDim2.new(4, 0, 5.5, 0)
    bb.AlwaysOnTop = true
    bb.Parent = espFolder

    local box = Instance.new("Frame")
    box.Size = UDim2.new(1, 0, 1, 0)
    box.BackgroundTransparency = 1
    box.Parent = bb

    local stroke = Instance.new("UIStroke")
    stroke.Color = getESPColor()
    stroke.Thickness = 2
    stroke.Parent = box

    local conn = RunService.RenderStepped:Connect(function()
        if not bb.Parent or not hrp.Parent then return end
        stroke.Color = getESPColor()
    end)
    table.insert(espConnections, conn)
end

-- Highlight ESP
local function createHighlightESP(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end

    local hl = Instance.new("Highlight")
    hl.Name = "HL_" .. player.Name
    hl.FillColor = getESPColor()
    hl.FillTransparency = 0.7
    hl.OutlineColor = getESPColor()
    hl.OutlineTransparency = 0
    hl.Adornee = char
    hl.Parent = espFolder

    local conn = RunService.RenderStepped:Connect(function()
        if not hl.Parent or not char.Parent then return end
        hl.FillColor = getESPColor()
        hl.OutlineColor = getESPColor()
    end)
    table.insert(espConnections, conn)
end

-- 3D Box ESP
local function create3DBoxESP(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local box = Instance.new("BoxHandleAdornment")
    box.Name = "3DBox_" .. player.Name
    box.Adornee = hrp
    box.Size = Vector3.new(4, 6, 2)
    box.Color3 = getESPColor()
    box.Transparency = 0.6
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Parent = espFolder

    local conn = RunService.RenderStepped:Connect(function()
        if not box.Parent or not hrp.Parent then return end
        box.Color3 = getESPColor()
    end)
    table.insert(espConnections, conn)
end

-- Skeleton ESP
local function createSkeletonESP(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end

    local bones_r15 = {
        {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
        {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
        {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
        {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
        {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"}
    }

    local bones_r6 = {
        {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
        {"Torso", "Left Leg"}, {"Torso", "Right Leg"}
    }

    local useBones = char:FindFirstChild("UpperTorso") and bones_r15 or bones_r6
    local lines = {}

    for _, bone in ipairs(useBones) do
        local line = Drawing.new("Line")
        line.Visible = false
        line.Color = getESPColor()
        line.Thickness = 2
        line.Transparency = 1
        table.insert(lines, {line = line, from = bone[1], to = bone[2]})
        table.insert(drawingObjects, line)
    end

    local conn = RunService.RenderStepped:Connect(function()
        if not espStates.SkeletonESP or not char.Parent then
            for _, l in ipairs(lines) do l.line.Visible = false end
            return
        end
        for _, l in ipairs(lines) do
            local fp = char:FindFirstChild(l.from)
            local tp = char:FindFirstChild(l.to)
            if fp and tp then
                local f, fv = Camera:WorldToViewportPoint(fp.Position)
                local t, tv = Camera:WorldToViewportPoint(tp.Position)
                if fv and tv then
                    l.line.From = Vector2.new(f.X, f.Y)
                    l.line.To = Vector2.new(t.X, t.Y)
                    l.line.Color = getESPColor()
                    l.line.Visible = true
                else
                    l.line.Visible = false
                end
            else
                l.line.Visible = false
            end
        end
    end)
    table.insert(espConnections, conn)
end

-- Tracer ESP
local function createTracerESP(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local line = Drawing.new("Line")
    line.Visible = false
    line.Color = getESPColor()
    line.Thickness = 1.5
    line.Transparency = 1
    table.insert(drawingObjects, line)

    local conn = RunService.RenderStepped:Connect(function()
        if not espStates.Tracer or not char.Parent or not hrp.Parent then
            line.Visible = false
            return
        end
        local screenSize = Camera.ViewportSize
        local bottom = Vector2.new(screenSize.X / 2, screenSize.Y)
        local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
        if onScreen then
            line.From = bottom
            line.To = Vector2.new(pos.X, pos.Y)
            line.Color = getESPColor()
            line.Visible = true
        else
            line.Visible = false
        end
    end)
    table.insert(espConnections, conn)
end

-- ============================================
-- UPDATE ALL ESP
-- ============================================

function updateAllESP()
    clearAllESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            if espStates.ESP then createNameESP(player) end
            if espStates.BoxESP then createBoxESP(player) end
            if espStates.SkeletonESP then createSkeletonESP(player) end
            if espStates.Highlights then createHighlightESP(player) end
            if espStates.Box3DESP then create3DBoxESP(player) end
            if espStates.Tracer then createTracerESP(player) end
        end
    end
end

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function()
        task.wait(1)
        updateAllESP()
    end)
end)

for _, p in pairs(Players:GetPlayers()) do
    p.CharacterAdded:Connect(function()
        task.wait(1)
        updateAllESP()
    end)
end

-- ============================================
-- RAINBOW LOOP
-- ============================================

RunService.RenderStepped:Connect(function(dt)
    if espStates.RainbowESP then
        rainbowHue = (rainbowHue + dt * 0.5) % 1
        currentRainbowColor = Color3.fromHSV(rainbowHue, 1, 1)
    else
        currentRainbowColor = accentColor
    end
end)

-- ============================================
-- AIMBOT LOGIC (FIXED)
-- ============================================

local function isVisible(targetPart)
    if not aimbotSettings.WallCheck then return true end
    local myChar = LocalPlayer.Character
    if not myChar then return false end
    local myHead = myChar:FindFirstChild("Head")
    if not myHead then return false end

    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.FilterDescendantsInstances = {myChar}

    local direction = (targetPart.Position - myHead.Position)
    local result = workspace:Raycast(myHead.Position, direction.Unit * direction.Magnitude, rayParams)

    if result then
        local hitModel = result.Instance:FindFirstAncestorOfClass("Model")
        if hitModel then
            local hitPlayer = Players:GetPlayerFromCharacter(hitModel)
            if hitPlayer and hitPlayer ~= LocalPlayer then
                return true
            end
        end
        return false
    end
    return true
end

local function getClosestInFOV()
    local closest = nil
    local closestDist = aimbotSettings.FOVRadius
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            if head then
                local humanoid = player.Character:FindFirstChildWhichIsA("Humanoid")
                if humanoid and humanoid.Health > 0 then
                    local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                    if onScreen then
                        local screenPoint = Vector2.new(screenPos.X, screenPos.Y)
                        local dist = (screenPoint - screenCenter).Magnitude
                        if dist < closestDist then
                            if isVisible(head) then
                                closest = head
                                closestDist = dist
                            end
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- Определяем мобильное устройство
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- Aimbot: на ПК зажимаем ПКМ, на телефоне работает автоматически когда включен
RunService.RenderStepped:Connect(function()
    -- FOV Circle update
    if aimbotSettings.ShowFOV then
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        fovCircle.Position = center
        fovCircle.Radius = aimbotSettings.FOVRadius
        fovCircle.Color = espStates.RainbowESP and currentRainbowColor or accentColor
        fovCircle.Visible = true
    else
        fovCircle.Visible = false
    end

    -- Aimbot
    if not aimbotSettings.Enabled then return end

    local shouldAim = false

    if isMobile then
        -- На телефоне аимбот работает всегда когда включен
        shouldAim = true
    else
        -- На ПК нужно зажать ПКМ (правую кнопку мыши)
        shouldAim = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
    end

    if shouldAim then
        local target = getClosestInFOV()
        if target then
            local targetCFrame = CFrame.lookAt(Camera.CFrame.Position, target.Position)
            -- Плавная наводка
            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 0.5)
        end
    end
end)

-- ============================================
-- TOGGLE BUTTON
-- ============================================

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleYunis"
ToggleBtn.Size = UDim2.new(0, 45, 0, 45)
ToggleBtn.Position = UDim2.new(0, 10, 0.5, -22)
ToggleBtn.BackgroundColor3 = accentColor
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Text = "Y"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 20
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Parent = ScreenGui

toggleBtnRef = ToggleBtn

local tCorner = Instance.new("UICorner")
tCorner.CornerRadius = UDim.new(1, 0)
tCorner.Parent = ToggleBtn

local tStroke = Instance.new("UIStroke")
tStroke.Color = accentColor
tStroke.Thickness = 2
tStroke.Parent = ToggleBtn

toggleStrokeRef = tStroke

-- Drag toggle button
local dragging = false
local dragStart, startPos

ToggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = ToggleBtn.Position
    end
end)

ToggleBtn.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        ToggleBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

ToggleBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if dragging then
            local delta = input.Position - dragStart
            if math.sqrt(delta.X ^ 2 + delta.Y ^ 2) < 5 then
                MainFrame.Visible = not MainFrame.Visible
            end
        end
        dragging = false
    end
end)

-- Drag main window
local frameDrag = false
local frameDragStart, frameStartPos

HeaderFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        frameDrag = true
        frameDragStart = input.Position
        frameStartPos = MainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if frameDrag and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - frameDragStart
        MainFrame.Position = UDim2.new(frameStartPos.X.Scale, frameStartPos.X.Offset + delta.X, frameStartPos.Y.Scale, frameStartPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        frameDrag = false
    end
end)

-- PC: RightShift
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

print("[Yunis Hub v1.1.1] Loaded!")
print("[Yunis Hub] RightShift or tap Y to toggle")
