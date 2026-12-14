
--==================================================
--              DAFFA HUB V1
--                BLOX FRUITS
--==================================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")

local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DAFFA_HUB_V1"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 470, 0, 310)
Main.Position = UDim2.new(0.5, -235, 0.5, -155)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundColor3 = Color3.fromRGB(10,10,10)
Title.Text = "DAFFA HUB V1"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- DRAG UI
local dragging = false
local dragStart, startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,130,1,-55)
Sidebar.Position = UDim2.new(0,0,0,50)
Sidebar.BackgroundColor3 = Color3.fromRGB(30,30,30)
Sidebar.Parent = Main

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-140,1,-60)
Content.Position = UDim2.new(0,135,0,55)
Content.BackgroundTransparency = 1
Content.Parent = Main

local function makeButton(parent,text,y,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,35)
    b.Position = UDim2.new(0,5,0,y)
    b.BackgroundColor3 = Color3.fromRGB(45,45,45)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.Parent = parent
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function clearContent()
    for _,v in pairs(Content:GetChildren()) do
        v:Destroy()
    end
end

local function makeToggle(text,y,callback)
    local active = false
    local b = makeButton(Content,text.." : OFF",y,function()
        active = not active
        b.Text = text.." : "..(active and "ON" or "OFF")
        callback(active)
    end)
end

local function showMain()
    clearContent()
    makeToggle("FPS Boost",5,function(on)
        if on then
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 100000
        else
            Lighting.GlobalShadows = true
        end
    end)
    makeToggle("Remove Effects",45,function(on)
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") then
                v.Enabled = not on
            end
        end
    end)
    makeToggle("Anti AFK",85,function(on)
        if on then
            Player.Idled:Connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end
    end)
end

local function showVisual()
    clearContent()
    makeButton(Content,"Visual Menu",5,function() end)
    makeToggle("Player ESP (local demo)",45,function(on)
        print("Player ESP:",on)
    end)
    makeToggle("Fruit ESP (local demo)",85,function(on)
        print("Fruit ESP:",on)
    end)
    makeButton(Content,"Fruit Finder (demo)",125,function()
        print("Fruit Finder belum diaktifkan")
    end)
end

local function showGame()
    clearContent()
    makeButton(Content,"Game Utilities",5,function() end)
    makeButton(Content,"Teleport (demo)",45,function()
        print("Teleport demo")
    end)
    makeButton(Content,"Auto Farm (not available)",85,function()
        print("Use legitimate gameplay")
    end)
    makeButton(Content,"Fast Attack (not available)",125,function()
        print("Use legitimate gameplay")
    end)
end

makeButton(Sidebar,"MAIN GAME",5,showGame)
makeButton(Sidebar,"VISUAL",45,showVisual)
makeButton(Sidebar,"ANTI LAG",85,showMain)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0,30,0,30)
Minimize.Position = UDim2.new(1,-35,0,7)
Minimize.Text = "-"
Minimize.Parent = Main

Minimize.MouseButton1Click:Connect(function()
    Sidebar.Visible = not Sidebar.Visible
    Content.Visible = not Content.Visible
    Main.Size = Sidebar.Visible and UDim2.new(0,470,0,310)
        or UDim2.new(0,470,0,45)
end)

showGame()
