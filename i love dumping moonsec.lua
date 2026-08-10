-- This file was protected with MoonSec V3 by Federal#9999

local Orion = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Orion/main/source"))()

local Window = Orion:MakeWindow({
    Name = "Pop It Trading ✨",
    HidePremium = false,
    IntroText = "Welcome",
    SaveConfig = true,
    ConfigFolder = "OrionTest"
})

-- Main Tab: Buy Mario Items
local BuyItemsTab = Window:MakeTab({
    Name = "Buy Mario Itms",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Section: Buy Items
local BuyItemsSection = BuyItemsTab:AddSection("Buy Items")

-- Buy Item Buttons
BuyItemsSection:AddButton({
    Name = "Buy Rainbow Star",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Rainbow Star"}))
    end
})

BuyItemsSection:AddButton({
    Name = "Buy Omb Bomb",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Omb Bomb"}))
    end
})

BuyItemsSection:AddButton({
    Name = "Buy Markio",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Markio"}))
    end
})

BuyItemsSection:AddButton({
    Name = "Buy Luisi",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Luisi"}))
    end
})

BuyItemsSection:AddButton({
    Name = "Buy Helloshi",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Helloshi"}))
    end
})

BuyItemsSection:AddButton({
    Name = "Buy Gold Coin",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Gold Coin"}))
    end
})

-- Section: Auto Buy Items
local AutoBuySection = BuyItemsTab:AddSection("Auto Buy Items")

-- Auto Buy Toggles
AutoBuySection:AddToggle({
    Name = "Auto Buy Rainbow Star",
    Default = false,
    Callback = function(state)
        _G.on = state
        while _G.on do
            wait()
            game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Rainbow Star"}))
        end
    end
})

AutoBuySection:AddToggle({
    Name = "Auto Buy Omb Bomb",
    Default = false,
    Callback = function(state)
        _G.on = state
        while _G.on do
            wait()
            game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Omb Bomb"}))
        end
    end
})

AutoBuySection:AddToggle({
    Name = "Auto Buy Markio",
    Default = false,
    Callback = function(state)
        _G.on = state
        while _G.on do
            wait()
            game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Markio"}))
        end
    end
})

AutoBuySection:AddToggle({
    Name = "Auto Buy Luisi",
    Default = false,
    Callback = function(state)
        _G.on = state
        while _G.on do
            wait()
            game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Luisi"}))
        end
    end
})

AutoBuySection:AddToggle({
    Name = "Auto Helloshi",
    Default = false,
    Callback = function(state)
        _G.on = state
        while _G.on do
            wait()
            game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Helloshi"}))
        end
    end
})

AutoBuySection:AddToggle({
    Name = "Auto Buy Gold Coin",
    Default = false,
    Callback = function(state)
        _G.on = state
        while _G.on do
            wait()
            game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Gold Coin"}))
        end
    end
})

-- Tab: Buy Offsls/Rbx
local BuyOffslsTab = Window:MakeTab({
    Name = "Buy Offsls/Rbx",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Section: Buy Hellokitty
local HellokittySection = BuyOffslsTab:AddSection("Buy Hellokitty")

HellokittySection:AddButton({
    Name = "Buy Hello Snow",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hello Snow"}))
    end
})

HellokittySection:AddButton({
    Name = "Buy Hello Scary",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hello Scary"}))
    end
})

HellokittySection:AddButton({
    Name = "Buy Hellow Catty",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hellow Catty"}))
    end
})

-- Section: Buy Valentine
local ValentineSection = BuyOffslsTab:AddSection("Buy Valentine")

ValentineSection:AddButton({
    Name = "Buy Heart Lightstick",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Lightstick"}))
    end
})

ValentineSection:AddButton({
    Name = "Buy Heart Headphones",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Headphones"}))
    end
})

ValentineSection:AddButton({
    Name = "Buy Corazón Cake",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Corazón Cake"}))
    end
})

ValentineSection:AddButton({
    Name = "Buy Heart Balloon",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Balloon"}))
    end
})

ValentineSection:AddButton({
    Name = "Buy Heart Gift",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Gift"}))
    end
})

ValentineSection:AddButton({
    Name = "Buy Heart Light",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Heart Light"}))
    end
})

-- Section: Buy Hand
local HandSection = BuyOffslsTab:AddSection("Buy Hand")

HandSection:AddButton({
    Name = "Buy Hand Rainbow",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Rainbow"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Black",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Black"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand White",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand White"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Red",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Red"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Orange",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Orange"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Pink",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Pink"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Purple",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Purple"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Blue",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Blue"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Cyan",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Cyan"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Green",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Green"}))
    end
})

HandSection:AddButton({
    Name = "Buy Hand Yellow",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Hand Yellow"}))
    end
})

-- Section: Buy Stranger Things item
local StrangerThingsSection = BuyOffslsTab:AddSection("Buy Stranger Things item")

StrangerThingsSection:AddButton({
    Name = "Buy Dart",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Dart"}))
    end
})

StrangerThingsSection:AddButton({
    Name = "Buy Demogorgan",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Demogorgan"}))
    end
})

StrangerThingsSection:AddButton({
    Name = "Buy Demogorgan Kawaii",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Demogorgan Kawaii"}))
    end
})

StrangerThingsSection:AddButton({
    Name = "Buy Retro Bike",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Retro Bike"}))
    end
})

StrangerThingsSection:AddButton({
    Name = "Buy Walky Talky",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Walky Talky"}))
    end
})

StrangerThingsSection:AddButton({
    Name = "Buy Green Ooze",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Green Ooze"}))
    end
})

-- Section: Buy Letters
local LettersSection = BuyOffslsTab:AddSection("Buy Letters")

LettersSection:AddButton({
    Name = "Buy F",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"F"}))
    end
})

LettersSection:AddButton({
    Name = "Buy E",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"E"}))
    end
})

LettersSection:AddButton({
    Name = "Buy D",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"D"}))
    end
})

LettersSection:AddButton({
    Name = "Buy C",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"C"}))
    end
})

LettersSection:AddButton({
    Name = "Buy B",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"B"}))
    end
})

LettersSection:AddButton({
    Name = "Buy A",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"A"}))
    end
})

-- Section: Buy Box Toy
local BoxToySection = BuyOffslsTab:AddSection("Buy Box Toy")

BoxToySection:AddButton({
    Name = "Buy Box Toy Harambe",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Harambe"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Lem",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Lem"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Sandman",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy SandMan"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Sanic",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Sanic"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy House",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy House"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Noob",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Noob"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Box Toy",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Box Toy"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Egg",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Egg"}))
    end
})

BoxToySection:AddButton({
    Name = "Buy Box Toy Air",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Box Toy Air"}))
    end
})

-- Section: Buy Code Item
local CodeItemSection = BuyOffslsTab:AddSection("Buy Code Item")

CodeItemSection:AddButton({
    Name = "Buy Tix Tox",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Tix Tox"}))
    end
})

CodeItemSection:AddButton({
    Name = "Buy Tweet",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Tweet"}))
    end
})

CodeItemSection:AddButton({
    Name = "Buy Inxta",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Inxta"}))
    end
})

CodeItemSection:AddButton({
    Name = "Buy XOX Controller",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"XOX Controller"}))
    end
})

CodeItemSection:AddButton({
    Name = "Buy Silver Trophy",
    Callback = function()
        game:GetService("ReplicatedStorage").RemoteEvents.BuyItemCash:FireServer(unpack({"Silver"}))
    end
})

-- Tab: Dupe! (Patched)
local DupeTab = Window:MakeTab({
    Name = "Dupe! (Patched)",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local DupeSection = DupeTab:AddSection("You Need A Piano To Dupe")

DupeSection:AddButton({
    Name = "Dupe",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Okayy182/random/main/ohh"))()
    end
})

DupeSection:AddButton({
    Name = "Better Dupe , By iShield",
    Callback = function()
        _G.credits = "Credits to iShield. DISCORD SERVER INVITE LINK: https://discord.gg/x57Xk65xZs"
        loadstring(game:HttpGet("https://raw.githubusercontent.com/iShield2005/scripts/master/shieldhubloader"))()
    end
})

-- Tab: Scripts
local ScriptsTab = Window:MakeTab({
    Name = "Scripts",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local ScamScriptSection = ScriptsTab:AddSection("Scam Script")

ScamScriptSection:AddButton({
    Name = "Fake Drop",
    Callback = function()
        print("Dont Forget To Subscribe")
    end
})

ScamScriptSection:AddButton({
    Name = "Better Fake Drop (Not Mine)",
    Callback = function()
        loadstring(game:HttpGet("https://pastebin.com/raw/0h2eAbfi"))()
    end
})

ScamScriptSection:AddButton({
    Name = "Reset",
    Callback = function()
        game.Players.LocalPlayer.Character.Head:Destroy()
    end
})

local ScriptsSection = ScriptsTab:AddSection("Scripts")

ScriptsSection:AddButton({
    Name = "Free XRay",
    Callback = function()
        game.Players.localPlayer.XRay.Value = true
    end
})

ScriptsSection:AddButton({
    Name = "Fly GUI",
    Callback = function()
        loadstring(game:HttpGet("https://gist.githubusercontent.com/meozoneYT/bf037dff9f0a70017304ddd67fdcd370/raw/e14e74f425b060df523343cf30b787074eb3c5d2/arceus%2520x%2520fly%25202%2520obflucator", true))()
    end
})

-- Tab: Credits
local CreditsTab = Window:MakeTab({
    Name = "Credits",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local CreditsSection = CreditsTab:AddSection("Script Made By")

CreditsSection:AddButton({
    Name = "Uhhh1230",
    Callback = function()
        game.Players.LocalPlayer.Character.RightHand:Destroy()
    end
})
