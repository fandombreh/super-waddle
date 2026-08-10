-- GUI Script for Pop It Trading (Without Orion)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PopItTradingGUI"
ScreenGui.Parent = Player:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- Create Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 450, 0, 600)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -300)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BackgroundTransparency = 0.95
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(255, 200, 100)
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
Title.BackgroundTransparency = 0.2
Title.Text = "Pop It Trading ✨"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextScaled = true
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = MainFrame
CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- Tab Buttons
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, 0, 0, 35)
TabContainer.Position = UDim2.new(0, 0, 0, 40)
TabContainer.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TabContainer.BackgroundTransparency = 0.3
TabContainer.Parent = MainFrame

local TabButtons = {}
local TabNames = {"Buy Items", "Offsls/Rbx", "Dupe", "Scripts", "Credits"}
local Tabs = {}

for i, name in ipairs(TabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 85, 1, -4)
    btn.Position = UDim2.new(0, 5 + ((i-1) * 88), 0, 2)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 75)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = TabContainer
    table.insert(TabButtons, btn)
    
    -- Create tab content
    local tabFrame = Instance.new("ScrollingFrame")
    tabFrame.Size = UDim2.new(1, -10, 1, -80)
    tabFrame.Position = UDim2.new(0, 5, 0, 80)
    tabFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    tabFrame.BackgroundTransparency = 0.5
    tabFrame.BorderSizePixel = 0
    tabFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabFrame.ScrollBarThickness = 6
    tabFrame.Visible = (i == 1)
    tabFrame.Parent = MainFrame
    table.insert(Tabs, tabFrame)
    
    btn.MouseButton1Click:Connect(function()
        for _, t in ipairs(Tabs) do
            t.Visible = false
        end
        tabFrame.Visible = true
    end)
end

-- Function to create sections and buttons
local function CreateSection(parent, title)
    local sectionLabel = Instance.new("TextLabel")
    sectionLabel.Size = UDim2.new(1, -10, 0, 30)
    sectionLabel.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 35)
    sectionLabel.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
    sectionLabel.BackgroundTransparency = 0.15
    sectionLabel.Text = title
    sectionLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    sectionLabel.TextScaled = true
    sectionLabel.Font = Enum.Font.GothamBold
    sectionLabel.Parent = parent
    
    -- Update canvas size
    parent.CanvasSize = UDim2.new(0, 0, 0, (#parent:GetChildren() + 1) * 35)
    
    return sectionLabel
end

local function AddButton(parent, text, callback)
    local btn = Instance.new("TextButton")
    local children = parent:GetChildren()
    local yPos = 0
    for _, child in ipairs(children) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then
            yPos = yPos + 35
        end
    end
    
    btn.Size = UDim2.new(0.95, 0, 0, 30)
    btn.Position = UDim2.new(0.025, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(65, 65, 85)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = parent
    
    btn.MouseButton1Click:Connect(callback)
    
    parent.CanvasSize = UDim2.new(0, 0, 0, yPos + 35)
    
    return btn
end

local function AddToggle(parent, text, callback)
    local toggleFrame = Instance.new("Frame")
    local children = parent:GetChildren()
    local yPos = 0
    for _, child in ipairs(children) do
        if child:IsA("TextButton") or child:IsA("TextLabel") or child:IsA("Frame") then
            yPos = yPos + 35
        end
    end
    
    toggleFrame.Size = UDim2.new(0.95, 0, 0, 30)
    toggleFrame.Position = UDim2.new(0.025, 0, 0, yPos)
    toggleFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    toggleFrame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = toggleFrame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 40, 0, 25)
    toggleBtn.Position = UDim2.new(0.8, 0, 0, 2.5)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    toggleBtn.Text = "OFF"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Parent = toggleFrame
    
    local state = false
    
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
            toggleBtn.Text = "ON"
        else
            toggleBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
            toggleBtn.Text = "OFF"
        end
        callback(state)
    end)
    
    parent.CanvasSize = UDim2.new(0, 0, 0, yPos + 35)
    
    return toggleFrame
end

-- ========== TAB 1: BUY ITEMS ==========
local BuyItemsTab = Tabs[1]

-- Section: Buy Items
CreateSection(BuyItemsTab, "Buy Items")
AddButton(BuyItemsTab, "Buy Rainbow Star", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Rainbow Star"}))
end)
AddButton(BuyItemsTab, "Buy Omb Bomb", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Omb Bomb"}))
end)
AddButton(BuyItemsTab, "Buy Markio", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Markio"}))
end)
AddButton(BuyItemsTab, "Buy Luisi", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Luisi"}))
end)
AddButton(BuyItemsTab, "Buy Helloshi", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Helloshi"}))
end)
AddButton(BuyItemsTab, "Buy Gold Coin", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Gold Coin"}))
end)
AddButton(BuyItemsTab, "Sparkly Boo", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Sparkly Boo"}))
end)
-- Section: Auto Buy
CreateSection(BuyItemsTab, "Auto Buy Items")
AddToggle(BuyItemsTab, "Auto Buy Rainbow Star", function(state)
    _G["AutoRainbowStar"] = state
    spawn(function()
        while _G["AutoRainbowStar"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Rainbow Star"}))
        end
    end)
end)
AddToggle(BuyItemsTab, "Auto Buy Omb Bomb", function(state)
    _G["AutoOmbBomb"] = state
    spawn(function()
        while _G["AutoOmbBomb"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Omb Bomb"}))
        end
    end)
end)
AddToggle(BuyItemsTab, "Auto Buy Markio", function(state)
    _G["AutoMarkio"] = state
    spawn(function()
        while _G["AutoMarkio"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Markio"}))
        end
    end)
end)
AddToggle(BuyItemsTab, "Auto Buy Luisi", function(state)
    _G["AutoLuisi"] = state
    spawn(function()
        while _G["AutoLuisi"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Luisi"}))
        end
    end)
end)
AddToggle(BuyItemsTab, "Auto Helloshi", function(state)
    _G["AutoHelloshi"] = state
    spawn(function()
        while _G["AutoHelloshi"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Helloshi"}))
        end
    end)
end)
AddToggle(BuyItemsTab, "Auto Buy Gold Coin", function(state)
    _G["AutoGoldCoin"] = state
    spawn(function()
        while _G["AutoGoldCoin"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Gold Coin"}))
        end
    end)
end)
AddToggle(BuyItemsTab, "Auto Buy Sparkly Boo", function(state)
    _G["AutoGoldCoin"] = state
    spawn(function()
        while _G["AutoGoldCoin"] do
            wait()
            ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Sparkly Boo"}))
        end
    end)
end)

-- ========== TAB 2: OFFSLS/RBX ==========
local OffslsTab = Tabs[2]

CreateSection(OffslsTab, "Buy Hellokitty")
AddButton(OffslsTab, "Buy Hello Snow", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Hello Snow"}))
end)
AddButton(OffslsTab, "Buy Hello Scary", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Hello Scary"}))
end)
AddButton(OffslsTab, "Buy Hellow Catty", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Hellow Catty"}))
end)

CreateSection(OffslsTab, "Buy Valentine")
AddButton(OffslsTab, "Buy Heart Lightstick", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Lightstick"}))
end)
AddButton(OffslsTab, "Buy Heart Headphones", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Headphones"}))
end)
AddButton(OffslsTab, "Buy Corazón Cake", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Corazón Cake"}))
end)
AddButton(OffslsTab, "Buy Heart Balloon", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Balloon"}))
end)
AddButton(OffslsTab, "Buy Heart Gift", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Gift"}))
end)
AddButton(OffslsTab, "Buy Heart Light", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Light"}))
end)

CreateSection(OffslsTab, "Buy Hand")
local hands = {"Rainbow", "Black", "White", "Red", "Orange", "Pink", "Purple", "Blue", "Cyan", "Green", "Yellow"}
for _, color in ipairs(hands) do
    AddButton(OffslsTab, "Buy Hand " .. color, function()
        ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Hand " .. color}))
    end)
end

CreateSection(OffslsTab, "Buy Stranger Things")
AddButton(OffslsTab, "Buy Dart", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Dart"}))
end)
AddButton(OffslsTab, "Buy Demogorgan", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Demogorgan"}))
end)
AddButton(OffslsTab, "Buy Demogorgan Kawaii", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Demogorgan Kawaii"}))
end)
AddButton(OffslsTab, "Buy Retro Bike", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Retro Bike"}))
end)
AddButton(OffslsTab, "Buy Walky Talky", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Walky Talky"}))
end)
AddButton(OffslsTab, "Buy Green Ooze", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Green Ooze"}))
end)

CreateSection(OffslsTab, "Buy Letters")
for _, letter in ipairs({"F", "E", "D", "C", "B", "A"}) do
    AddButton(OffslsTab, "Buy " .. letter, function()
        ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({letter}))
    end)
end

CreateSection(OffslsTab, "Buy Box Toy")
local boxToys = {"Harambe", "Lem", "SandMan", "Sanic", "House", "Noob", "Box Toy", "Egg", "Air"}
for _, toy in ipairs(boxToys) do
    AddButton(OffslsTab, "Buy Box Toy " .. toy, function()
        ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy " .. toy}))
    end)
end

CreateSection(OffslsTab, "Buy Code Item")
AddButton(OffslsTab, "Buy Tix Tox", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Tix Tox"}))
end)
AddButton(OffslsTab, "Buy Tweet", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Tweet"}))
end)
AddButton(OffslsTab, "Buy Inxta", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Inxta"}))
end)
AddButton(OffslsTab, "Buy XOX Controller", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"XOX Controller"}))
end)
AddButton(OffslsTab, "Buy Silver Trophy", function()
    ReplicatedStorage.RemoteEvents.BuyItemCash:FireServer(unpack({"Silver"}))
end)

-- ========== TAB 3: DUPE ==========
local DupeTab = Tabs[3]
CreateSection(DupeTab, "You Need A Piano To Dupe")
AddButton(DupeTab, "Dupe", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Okayy182/random/main/ohh"))()
end)
AddButton(DupeTab, "Better Dupe, By iShield", function()
    _G.credits = "Credits to iShield. DISCORD SERVER INVITE LINK: https://discord.gg/x57Xk65xZs"
    loadstring(game:HttpGet("https://raw.githubusercontent.com/iShield2005/scripts/master/shieldhubloader"))()
end)

-- ========== TAB 4: SCRIPTS ==========
local ScriptsTab = Tabs[4]
CreateSection(ScriptsTab, "Scam Script")
AddButton(ScriptsTab, "Fake Drop", function()
    print("Dont Forget To Subscribe")
end)
AddButton(ScriptsTab, "Better Fake Drop (Not Mine)", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/0h2eAbfi"))()
end)
AddButton(ScriptsTab, "Reset", function()
    game.Players.LocalPlayer.Character.Head:Destroy()
end)

CreateSection(ScriptsTab, "Scripts")
AddButton(ScriptsTab, "Free XRay", function()
    game.Players.localPlayer.XRay.Value = true
end)
AddButton(ScriptsTab, "Fly GUI", function()
    loadstring(game:HttpGet("https://gist.githubusercontent.com/meozoneYT/bf037dff9f0a70017304ddd67fdcd370/raw/e14e74f425b060df523343cf30b787074eb3c5d2/arceus%2520x%2520fly%25202%2520obflucator", true))()
end)

-- ========== TAB 5: CREDITS ==========
local CreditsTab = Tabs[5]
CreateSection(CreditsTab, "Script Made By")
AddButton(CreditsTab, "Uhhh1230", function()
    game.Players.LocalPlayer.Character.RightHand:Destroy()
end)

-- Create a toggle button to reopen GUI if closed
local ToggleGUI = Instance.new("TextButton")
ToggleGUI.Size = UDim2.new(0, 40, 0, 40)
ToggleGUI.Position = UDim2.new(0, 10, 1, -50)
ToggleGUI.BackgroundColor3 = Color3.fromRGB(255, 200, 100)
ToggleGUI.Text = "⚙"
ToggleGUI.TextColor3 = Color3.fromRGB(0, 0, 0)
ToggleGUI.TextScaled = true
ToggleGUI.Font = Enum.Font.GothamBold
ToggleGUI.Parent = ScreenGui
ToggleGUI.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
