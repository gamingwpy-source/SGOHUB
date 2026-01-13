--[[
    SGO HUB UI REPLICA - V88 (CUSTOM 2 STUDS + 40S DELAY)
    
    PERUBAHAN:
    1. FARMING DISTANCE: 2 Studs (Sangat dekat).
    2. BOSS DELAY: 40 Detik jeda sebelum lanjut boss berikutnya.
    3. UI & FITUR LAIN: Tetap sama seperti V87 (Dark Theme, Instant TP, Config).
]]

-- 1. INIT
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera

local lp = Players.LocalPlayer
local mouse = lp:GetMouse()

pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "SGO HUB V88",
        Text = "2 Studs & 40s Delay Active",
        Duration = 3
    })
end)

-- ====================================================
-- 2. SETUP UI (PRIORITAS UTAMA)
-- ====================================================
local guiName = "SGOHub_V88_Custom"
local targetParent = lp:WaitForChild("PlayerGui")

if targetParent:FindFirstChild(guiName) then
    targetParent[guiName]:Destroy()
end

local UIConfig = {
    MainColor = Color3.fromRGB(20, 22, 35), 
    SidebarColor = Color3.fromRGB(13, 15, 20), 
    AccentColor = Color3.fromRGB(220, 80, 80), 
    ListBgColor = Color3.fromRGB(40, 10, 10), 
    HoverColor = Color3.fromRGB(255, 255, 255), 
    TextColor = Color3.fromRGB(240, 240, 240),
    BtnColor = Color3.fromRGB(35, 37, 50),
    ToggleOn = Color3.fromRGB(46, 204, 113),
    ToggleOff = Color3.fromRGB(60, 60, 60),
    SizeX = 600, 
    SizeY = 360  
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.Parent = targetParent
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, UIConfig.SizeX, 0, UIConfig.SizeY)
MainFrame.Position = UDim2.new(0.5, -(UIConfig.SizeX/2), 0.5, -(UIConfig.SizeY/2))
MainFrame.BackgroundColor3 = UIConfig.MainColor
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0.25, 0, 1, 0)
Sidebar.BackgroundColor3 = UIConfig.SidebarColor
Sidebar.Parent = MainFrame

local LogoLabel = Instance.new("TextLabel")
LogoLabel.Size = UDim2.new(1, -20, 0, 60)
LogoLabel.Position = UDim2.new(0, 20, 0, 10)
LogoLabel.BackgroundTransparency = 1
LogoLabel.Text = "<font color='rgb(220,80,80)'>SGO</font> HUB"
LogoLabel.RichText = true
LogoLabel.Font = Enum.Font.GothamBold
LogoLabel.TextSize = 22
LogoLabel.TextXAlignment = Enum.TextXAlignment.Left
LogoLabel.TextColor3 = UIConfig.TextColor
LogoLabel.Parent = Sidebar

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, 0, 0.8, 0)
TabContainer.Position = UDim2.new(0, 0, 0.2, 0)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = Sidebar

-- CONTENT
local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(0.75, 0, 1, 0)
ContentArea.Position = UDim2.new(0.25, 0, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(0.5, 0, 0, 60)
HeaderTitle.Position = UDim2.new(0.05, 0, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "Dashboard"
HeaderTitle.Font = Enum.Font.GothamMedium
HeaderTitle.TextSize = 20
HeaderTitle.TextColor3 = UIConfig.TextColor
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.Parent = ContentArea

-- CONTROLS
local ControlButtons = Instance.new("Frame")
ControlButtons.Size = UDim2.new(0.2, 0, 0, 40)
ControlButtons.Position = UDim2.new(0.75, 0, 0, 10)
ControlButtons.BackgroundTransparency = 1
ControlButtons.Parent = ContentArea

local OpenBtn = Instance.new("TextButton")
OpenBtn.Name = "OpenBtn"
OpenBtn.Size = UDim2.new(0, 50, 0, 50)
OpenBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
OpenBtn.BackgroundColor3 = UIConfig.SidebarColor
OpenBtn.Text = "SGO"
OpenBtn.TextColor3 = UIConfig.AccentColor
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 10)

local DropdownClosers = {} 
local function CloseAllDropdowns() for _, f in pairs(DropdownClosers) do pcall(f) end end

local function createControlBtn(symbol, name, callback)
    local btn = Instance.new("TextButton")
    btn.Text = symbol
    btn.Size = UDim2.new(0, 30, 0, 30)
    btn.BackgroundTransparency = 1
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 18
    btn.Font = Enum.Font.GothamBold
    btn.Parent = ControlButtons
    if name == "Close" then btn.Position = UDim2.new(0.6, 0, 0, 0) end 
    if name == "Min" then btn.Position = UDim2.new(0.1, 0, 0, 0) end
    btn.MouseButton1Click:Connect(callback)
end

createControlBtn("—", "Min", function() CloseAllDropdowns(); MainFrame.Visible = false; OpenBtn.Visible = true end)
createControlBtn("X", "Close", function() ScreenGui:Destroy() end)
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = true; OpenBtn.Visible = false end)

-- PAGES
local PagesFolder = Instance.new("Folder")
PagesFolder.Name = "Pages"
PagesFolder.Parent = ContentArea

local function SwitchTab(tabName, titleText)
    CloseAllDropdowns()
    HeaderTitle.Text = titleText
    for _, page in pairs(PagesFolder:GetChildren()) do page.Visible = false end
    if PagesFolder:FindFirstChild(tabName) then PagesFolder[tabName].Visible = true end
end

local function createPage(pageName)
    local page = Instance.new("ScrollingFrame")
    page.Name = pageName
    page.Size = UDim2.new(0.94, 0, 0.85, 0)
    page.Position = UDim2.new(0.03, 0, 0.15, 0)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = UIConfig.AccentColor
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.Visible = false
    page.Parent = PagesFolder
    local layout = Instance.new("UIListLayout")
    layout.Parent = page
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder 
    return page
end

local Page_Dashboard = createPage("Dashboard")
local Page_Menu = createPage("Menu")
local Page_Teleport = createPage("Teleport")
local Page_Settings = createPage("Settings") 
Page_Dashboard.Visible = true

local function createTabBtn(text, icon, targetPageName)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 45)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = TabContainer
    local indicator = Instance.new("Frame") indicator.Size = UDim2.new(0, 4, 0.6, 0) indicator.Position = UDim2.new(0, 0, 0.2, 0) indicator.BackgroundColor3 = UIConfig.AccentColor indicator.BackgroundTransparency = 1 indicator.Parent = btn
    local btnText = Instance.new("TextLabel") btnText.Text = icon .. "   " .. text btnText.Size = UDim2.new(0.8, 0, 1, 0) btnText.Position = UDim2.new(0.2, 0, 0, 0) btnText.BackgroundTransparency = 1 btnText.TextColor3 = Color3.fromRGB(150, 150, 160) btnText.Font = Enum.Font.GothamMedium btnText.TextSize = 13 btnText.TextXAlignment = Enum.TextXAlignment.Left btnText.Parent = btn
    btn.MouseButton1Click:Connect(function()
        for _, otherBtn in pairs(TabContainer:GetChildren()) do if otherBtn:IsA("TextButton") then otherBtn:FindFirstChild("Frame").BackgroundTransparency = 1 otherBtn:FindFirstChild("TextLabel").TextColor3 = Color3.fromRGB(150, 150, 160) end end
        indicator.BackgroundTransparency = 0
        btnText.TextColor3 = Color3.fromRGB(255, 255, 255)
        SwitchTab(targetPageName, text)
    end)
end

local UIList = Instance.new("UIListLayout") UIList.Parent = TabContainer UIList.SortOrder = Enum.SortOrder.LayoutOrder UIList.Padding = UDim.new(0, 5)
createTabBtn("Dashboard", "🏠", "Dashboard")
createTabBtn("Menu", "📖", "Menu")
createTabBtn("Teleport", "👤", "Teleport")
createTabBtn("Settings", "⚙️", "Settings")

-- ====================================================
-- 3. UI COMPONENTS
-- ====================================================
local function createSectionWrapper(parentPage, sectionTitle, contentHeight)
    local wrapper = Instance.new("Frame") wrapper.Name = sectionTitle .. "Wrapper" wrapper.Size = UDim2.new(1, 0, 0, 45) wrapper.BackgroundTransparency = 1 wrapper.ClipsDescendants = true wrapper.Parent = parentPage
    local headerBtn = Instance.new("TextButton") headerBtn.Text = sectionTitle headerBtn.Size = UDim2.new(1, 0, 0, 45) headerBtn.BackgroundColor3 = Color3.fromRGB(28, 30, 42) headerBtn.TextColor3 = Color3.fromRGB(220, 220, 220) headerBtn.Font = Enum.Font.Gotham headerBtn.TextSize = 14 headerBtn.TextXAlignment = Enum.TextXAlignment.Left headerBtn.Parent = wrapper
    local pad = Instance.new("UIPadding") pad.PaddingLeft = UDim.new(0, 15) pad.Parent = headerBtn
    local redLine = Instance.new("Frame") redLine.Size = UDim2.new(0, 3, 0.6, 0) redLine.Position = UDim2.new(0, -15, 0.2, 0) redLine.BackgroundColor3 = UIConfig.AccentColor redLine.BackgroundTransparency = 1 redLine.Parent = headerBtn
    local arrow = Instance.new("TextLabel") arrow.Text = ">" arrow.Size = UDim2.new(0, 30, 1, 0) arrow.Position = UDim2.new(0.9, 0, 0, 0) arrow.BackgroundTransparency = 1 arrow.TextColor3 = Color3.fromRGB(100, 100, 100) arrow.Font = Enum.Font.GothamBold arrow.Parent = headerBtn
    Instance.new("UICorner", headerBtn).CornerRadius = UDim.new(0, 6)
    local contentFrame = Instance.new("Frame") contentFrame.Size = UDim2.new(1, 0, 0, contentHeight) contentFrame.Position = UDim2.new(0, 0, 0, 50) contentFrame.BackgroundTransparency = 1 contentFrame.Parent = wrapper
    local layout = Instance.new("UIListLayout") layout.Parent = contentFrame layout.Padding = UDim.new(0, 5)
    local isOpen = false
    headerBtn.MouseButton1Click:Connect(function() CloseAllDropdowns() isOpen = not isOpen if isOpen then TweenService:Create(wrapper, TweenInfo.new(0.3), {Size = UDim2.new(1, 0, 0, contentHeight + 50)}):Play() arrow.Rotation = 90 redLine.BackgroundTransparency = 0 headerBtn.TextColor3 = Color3.new(1,1,1) else TweenService:Create(wrapper, TweenInfo.new(0.3), {Size = UDim2.new(1, 0, 0, 45)}):Play() arrow.Rotation = 0 redLine.BackgroundTransparency = 1 headerBtn.TextColor3 = Color3.fromRGB(220, 220, 220) end end)
    return contentFrame
end

local function addRedThemeDropdown(parentFrame, text, listItems, customCallback)
    local box = Instance.new("Frame") box.Size = UDim2.new(1, 0, 0, 40) box.BackgroundColor3 = Color3.fromRGB(25, 25, 35) box.Parent = parentFrame Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    local lbl = Instance.new("TextLabel") lbl.Text = text lbl.Size = UDim2.new(0.4, 0, 1, 0) lbl.Position = UDim2.new(0.05, 0, 0, 0) lbl.BackgroundTransparency = 1 lbl.TextColor3 = Color3.fromRGB(200, 200, 200) lbl.TextXAlignment = Enum.TextXAlignment.Left lbl.Font = Enum.Font.Gotham lbl.TextSize = 13 lbl.Parent = box
    local trigger = Instance.new("TextButton") trigger.Text = "None" trigger.Size = UDim2.new(0.45, 0, 0.8, 0) trigger.Position = UDim2.new(0.5, 0, 0.1, 0) trigger.BackgroundColor3 = Color3.fromRGB(40, 40, 50) trigger.TextColor3 = Color3.fromRGB(150, 150, 150) trigger.Font = Enum.Font.Gotham trigger.TextSize = 12 trigger.Parent = box Instance.new("UICorner", trigger).CornerRadius = UDim.new(0, 4)
    local dropdownContainer = Instance.new("Frame") dropdownContainer.Size = UDim2.new(0, 200, 0, 180) dropdownContainer.BackgroundColor3 = UIConfig.ListBgColor dropdownContainer.BorderColor3 = UIConfig.AccentColor dropdownContainer.BorderSizePixel = 1 dropdownContainer.BackgroundTransparency = 0 dropdownContainer.ZIndex = 100 dropdownContainer.Visible = false dropdownContainer.Parent = ScreenGui Instance.new("UICorner", dropdownContainer).CornerRadius = UDim.new(0, 6)
    local searchBox = Instance.new("TextBox") searchBox.Size = UDim2.new(1, -10, 0, 30) searchBox.Position = UDim2.new(0, 5, 0, 5) searchBox.BackgroundColor3 = Color3.new(0,0,0) searchBox.BackgroundTransparency = 0.2 searchBox.TextColor3 = Color3.fromRGB(200, 200, 200) searchBox.PlaceholderText = "Search" searchBox.Text = "" searchBox.Font = Enum.Font.Gotham searchBox.TextSize = 12 searchBox.Parent = dropdownContainer Instance.new("UICorner", searchBox).CornerRadius = UDim.new(0, 4)
    local scrollList = Instance.new("ScrollingFrame") scrollList.Size = UDim2.new(1, 0, 1, -40) scrollList.Position = UDim2.new(0, 0, 0, 40) scrollList.BackgroundTransparency = 1 scrollList.ScrollBarThickness = 2 scrollList.ScrollBarImageColor3 = UIConfig.AccentColor scrollList.Parent = dropdownContainer
    local dLayout = Instance.new("UIListLayout") dLayout.Parent = scrollList dLayout.SortOrder = Enum.SortOrder.LayoutOrder
    local allButtons = {}
    
    local function UpdateDropdownList(newItems)
        for _, c in pairs(scrollList:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
        allButtons = {}
        for _, item in pairs(newItems) do
            local btn = Instance.new("TextButton") btn.Text = item btn.Size = UDim2.new(1, 0, 0, 30) btn.BackgroundColor3 = UIConfig.HoverColor btn.BackgroundTransparency = 1 btn.AutoButtonColor = false btn.TextColor3 = Color3.fromRGB(230, 230, 230) btn.Font = Enum.Font.GothamBold btn.TextSize = 13 btn.Parent = scrollList 
            table.insert(allButtons, btn)
            btn.MouseButton1Click:Connect(function() 
                for _, b in pairs(allButtons) do b.BackgroundTransparency = 1 end 
                trigger.Text = item trigger.TextColor3 = Color3.new(1,1,1) dropdownContainer.Visible = false 
                if customCallback then customCallback(item) end 
            end) 
        end 
        scrollList.CanvasSize = UDim2.new(0, 0, 0, #newItems * 30) 
    end
    UpdateDropdownList(listItems)
    
    local isOpen = false
    local function Close() isOpen = false dropdownContainer.Visible = false end
    table.insert(DropdownClosers, Close)
    
    trigger.MouseButton1Click:Connect(function() 
        if isOpen then Close() else CloseAllDropdowns() isOpen = true 
            local p = trigger.AbsolutePosition dropdownContainer.Position = UDim2.new(0, p.X + 40, 0, p.Y + 35) dropdownContainer.Visible = true 
        end 
    end)
    RunService.RenderStepped:Connect(function() if isOpen and dropdownContainer.Visible then local p = trigger.AbsolutePosition dropdownContainer.Position = UDim2.new(0, p.X + 40, 0, p.Y + 35) end end)
    
    return {UpdateList = UpdateDropdownList, SetText = function(v) trigger.Text = v or "None" end}
end

local function addToggle(parent, text, callback)
    local box = Instance.new("Frame") box.Size = UDim2.new(1, 0, 0, 40) box.BackgroundColor3 = Color3.fromRGB(25, 25, 35) box.Parent = parent Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    local lbl = Instance.new("TextLabel") lbl.Text = text lbl.Size = UDim2.new(0.6, 0, 1, 0) lbl.Position = UDim2.new(0.05, 0, 0, 0) lbl.BackgroundTransparency = 1 lbl.TextColor3 = Color3.fromRGB(200, 200, 200) lbl.TextXAlignment = Enum.TextXAlignment.Left lbl.Font = Enum.Font.Gotham lbl.TextSize = 12 lbl.Parent = box
    local switch = Instance.new("Frame") switch.Size = UDim2.new(0, 40, 0, 20) switch.Position = UDim2.new(0.85, 0, 0.25, 0) switch.BackgroundColor3 = UIConfig.ToggleOff switch.Parent = box Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)
    local knob = Instance.new("Frame") knob.Size = UDim2.new(0, 16, 0, 16) knob.Position = UDim2.new(0, 2, 0.5, -8) knob.BackgroundColor3 = Color3.new(1,1,1) knob.Parent = switch Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local btn = Instance.new("TextButton") btn.Size = UDim2.new(1, 0, 1, 0) btn.BackgroundTransparency = 1 btn.Text = "" btn.Parent = box
    local isOn = false
    local function SetState(s) isOn = s 
        if isOn then TweenService:Create(switch, TweenInfo.new(0.2), {BackgroundColor3 = UIConfig.ToggleOn}):Play() TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
        else TweenService:Create(switch, TweenInfo.new(0.2), {BackgroundColor3 = UIConfig.ToggleOff}):Play() TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8)}):Play() end
        if callback then callback(isOn) end
    end
    btn.MouseButton1Click:Connect(function() SetState(not isOn) end)
end

local function addButton(parent, text, callback)
    local btn = Instance.new("TextButton") btn.Text = text btn.Size = UDim2.new(1, 0, 0, 40) btn.BackgroundColor3 = UIConfig.BtnColor btn.TextColor3 = UIConfig.TextColor btn.Font = Enum.Font.GothamBold btn.TextSize = 12 btn.Parent = parent Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
end

-- ====================================================
-- 4. DATABASE & SETTINGS
-- ====================================================
local BossRealIDs = {["Gladazon"]="Monster_259", ["Flaragon"]="Monster_357", ["Mountusk"]="Monster_398", ["Shadeknight"]="Monster_427", ["Gildron"]="Monster_29020"}
local BossOrder = {"Flaragon", "Gladazon", "Mountusk", "Shadeknight", "Gildron"}
local BossLocations = {["Flaragon"]=CFrame.new(-9, -91, -1486), ["Gladazon"]=CFrame.new(-2302, 46, -1381), ["Mountusk"]=CFrame.new(-2302, 46, -1381), ["Shadeknight"]=CFrame.new(2945, -35, 1864), ["Gildron"]=CFrame.new(730, -27, -3676)}
local IslandLocations = {["Skyheart Isle"]=CFrame.new(570, 3486, -233), ["Starter Island"]=CFrame.new(85, -50, 670), ["Volcano"]=CFrame.new(147, -109, -1002), ["Frost Isle"]=CFrame.new(-2156, -108, -953), ["Neverland"]=CFrame.new(2819, -113, 1681), ["Duneveil Isle"]=CFrame.new(727, -106, -3176)}

local Settings = {Speed=16, SpeedOn=false, JumpOn=false, Boss="None", Mob="None", Mat="None", AutoBoss=false, AutoAll=false, AutoMob=false, AutoMat=false, AutoAtk=false}

-- CONFIG SYSTEM
local function Save() if writefile then writefile("SGOHub_Config.json", HttpService:JSONEncode(Settings)) game.StarterGui:SetCore("SendNotification", {Title="Config", Text="Saved!"}) end end
local function Load() if isfile and isfile("SGOHub_Config.json") then local d=HttpService:JSONDecode(readfile("SGOHub_Config.json")) for k,v in pairs(d) do Settings[k]=v end game.StarterGui:SetCore("SendNotification", {Title="Config", Text="Loaded!"}) end end

-- MOVEMENT & PETS
local function InstantTP(cf) if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then lp.Character.HumanoidRootPart.CFrame = cf end end

local function TweenTo(targetCFrame)
    if not lp.Character or not lp.Character:FindFirstChild("HumanoidRootPart") then return end
    local hrp = lp.Character.HumanoidRootPart
    local dist = (hrp.Position - targetCFrame.Position).Magnitude
    if dist <= 10 then hrp.CFrame = targetCFrame return true end
    TweenService:Create(hrp, TweenInfo.new(dist/350, Enum.EasingStyle.Linear), {CFrame = targetCFrame}):Play()
    if not hrp:FindFirstChild("AntiFall") then local bv = Instance.new("BodyVelocity", hrp) bv.Name = "AntiFall" bv.Velocity = Vector3.zero bv.MaxForce = Vector3.new(9e9, 9e9, 9e9) end
    return false
end

local function StopTween() if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then local bv = lp.Character.HumanoidRootPart:FindFirstChild("AntiFall") if bv then bv:Destroy() end end end

local function CommandPets(target)
    if target then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2))
    end
end

local function FindBoss(name)
    local t = Workspace:FindFirstChild(name, true)
    if t and t:FindFirstChild("Humanoid") and t.Humanoid.Health > 0 and t:FindFirstChild("HumanoidRootP