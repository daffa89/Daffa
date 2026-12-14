
--==================================================
--                 DAFFA HUB V1
--                    FISH IT
--==================================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local Gui = Instance.new("ScreenGui")
Gui.Name = "DAFFA_HUB_V1"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

-- COLORS
local BLACK = Color3.fromRGB(8,8,8)
local DARK = Color3.fromRGB(18,18,18)
local GRAY = Color3.fromRGB(40,40,40)
local WHITE = Color3.fromRGB(245,245,245)

-- MAIN FRAME
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(520,340)
Main.Position = UDim2.new(.5,-260,.5,-170)
Main.BackgroundColor3 = BLACK
Main.Visible = false
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius =
    UDim.new(0,12)

local Stroke = Instance.new("UIStroke",Main)
Stroke.Color = Color3.fromRGB(90,90,90)
Stroke.Thickness = 1.3

-- TITLE
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,48)
Title.BackgroundColor3 = DARK
Title.Text = "DAFFA HUB V1"
Title.TextColor3 = WHITE
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = Main

Instance.new("UICorner",Title).CornerRadius =
    UDim.new(0,10)

-- D BUTTON
local Open = Instance.new("TextButton")
Open.Size = UDim2.fromOffset(58,58)
Open.Position = UDim2.new(0,25,.5,-29)
Open.BackgroundColor3 = Color3.fromRGB(0,0,0)
Open.Text = "D"
Open.TextColor3 = WHITE
Open.TextSize = 38
Open.Font = Enum.Font.GothamBlack
Open.Parent = Gui

Instance.new("UICorner",Open).CornerRadius =
    UDim.new(0,9)

local OpenStroke = Instance.new("UIStroke",Open)
OpenStroke.Color = Color3.fromRGB(110,110,110)
OpenStroke.Thickness = 1.5

Open.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- DRAG
local function MakeDraggable(obj)
    local dragging = false
    local dragStart, startPos

    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = obj.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            obj.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

MakeDraggable(Main)
MakeDraggable(Open)

-- SIDEBAR
local Side = Instance.new("Frame")
Side.Size = UDim2.new(0,145,1,-55)
Side.Position = UDim2.new(0,0,0,50)
Side.BackgroundColor3 = DARK
Side.Parent = Main

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1,-155,1,-60)
Content.Position = UDim2.new(0,150,0,55)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.CanvasSize = UDim2.new(0,0,0,600)
Content.Parent = Main

local Layout = Instance.new("UIListLayout",Content)
Layout.Padding = UDim.new(0,8)

local function Button(parent,text,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,38)
    b.BackgroundColor3 = GRAY
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Parent = parent

    Instance.new("UICorner",b).CornerRadius =
        UDim.new(0,7)

    b.MouseButton1Click:Connect(callback)
    return b
end

local function Clear()
    for _,v in pairs(Content:GetChildren()) do
        if v:IsA("TextButton") or v:IsA("TextBox")
            or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
end

local function Toggle(name,callback)
    local active = false
    local b

    b = Button(Content,name.." : OFF",function()
        active = not active
        b.Text = name.." : "..(active and "ON" or "OFF")
        callback(active)
    end)
end

-- MAIN MENU
local function MainMenu()
    Clear()

    Toggle("Auto Fish (API needed)",function(on)
        print("Auto Fish:",on)
    end)

    Toggle("Auto Shake (API needed)",function(on)
        print("Auto Shake:",on)
    end)

    Toggle("Auto Catch (API needed)",function(on)
        print("Auto Catch:",on)
    end)

    Toggle("Auto Sell (API needed)",function(on)
        print("Auto Sell:",on)
    end)

    local Amount = Instance.new("TextBox")
    Amount.Size = UDim2.new(1,-10,0,38)
    Amount.BackgroundColor3 = GRAY
    Amount.PlaceholderText = "Sell setiap berapa ikan?"
    Amount.Text = "50"
    Amount.TextColor3 = WHITE
    Amount.Font = Enum.Font.Gotham
    Amount.TextSize = 13
    Amount.Parent = Content
    Instance.new("UICorner",Amount).CornerRadius =
        UDim.new(0,7)

    Amount.FocusLost:Connect(function()
        local number = tonumber(Amount.Text)
        if number and number >= 1 then
            print("Sell target:",math.floor(number))
        else
            Amount.Text = "50"
        end
    end)
end

-- TELEPORT MENU
local function TeleportMenu()
    Clear()

    local Islands = {
        "Fisherman Island",
        "Kohana Island",
        "Kohana Volcano",
        "Coral Reefs",
        "Esoteric Depths",
        "Open Ocean",
        "Lost Isle",
        "Classic Island",
        "Crater Island",
        "Tropical Grove",
        "Ancient Jungle",
        "Copper Canyon",
        "The Mines",
        "Mariana Trench",
        "Sky Island",
        "Arcadia"
    }

    for _,island in ipairs(Islands) do
        Button(Content,island,function()
            print("Selected island:",island)
        end)
    end
end

-- VISUAL MENU
local function VisualMenu()
    Clear()

    Toggle("Fish ESP (visual API needed)",function(on)
        print("Fish ESP:",on)
    end)

    Toggle("Player ESP (visual API needed)",function(on)
        print("Player ESP:",on)
    end)
end

-- SETTINGS MENU
local function SettingsMenu()
    Clear()

    Toggle("FPS Boost",function(on)
        Lighting.GlobalShadows = not on
        Lighting.FogEnd = on and 100000 or 100000
    end)

    Toggle("Remove Effects",function(on)
        for _,v in ipairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter")
                or v:IsA("Trail") then
                v.Enabled = not on
            end
        end
    end)

    Toggle("Anti AFK",function(on)
        print("Anti AFK:",on)
    end)
end

-- SIDEBAR BUTTONS
Button(Side,"MAIN GAME",MainMenu)
Button(Side,"TELEPORT",TeleportMenu)
Button(Side,"VISUAL",VisualMenu)
Button(Side,"SETTINGS",SettingsMenu)

-- MINIMIZE
Button(Side,"CLOSE MENU",function()
    Main.Visible = false
end)

MainMenu()

print("DAFFA HUB V1 Loaded")
