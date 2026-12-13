
--================================================
--              DAFFA HUB V2
--================================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local PG = player:WaitForChild("PlayerGui")

-- GANTI DENGAN ID GAMBAR ASTA
local LOGO_ID = "rbxassetid://YOUR_IMAGE_ID"

-- SETTINGS
local flyEnabled = false
local flySpeed = 50
local flyHeight = 0
local espEnabled = false
local blackMode = true

local movers = {}
local espObjects = {}
local savedGraphics = {}

-- CLEAN OLD GUI
local old = PG:FindFirstChild("DaffaHub")
if old then old:Destroy() end

--================================================
-- GUI
--================================================

local gui = Instance.new("ScreenGui")
gui.Name = "DaffaHub"
gui.ResetOnSpawn = false
gui.Parent = PG

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(450,320)
frame.Position = UDim2.new(0.5,-225,0.5,-160)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner",frame).CornerRadius =
    UDim.new(0,12)

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-55,0,42)
title.Position = UDim2.fromOffset(12,0)
title.BackgroundTransparency = 1
title.Text = "DAFFA HUB"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

-- CLOSE
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35,32)
close.Position = UDim2.new(1,-42,0,5)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(190,35,35)
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = frame

Instance.new("UICorner",close).CornerRadius =
    UDim.new(0,7)

-- OPEN LOGO
local open = Instance.new("ImageButton")
open.Size = UDim2.fromOffset(65,65)
open.Position = UDim2.new(0,15,0.5,-32)
open.BackgroundColor3 = Color3.fromRGB(20,20,20)
open.Image = LOGO_ID
open.ScaleType = Enum.ScaleType.Crop
open.Visible = false
open.Parent = gui

Instance.new("UICorner",open).CornerRadius =
    UDim.new(0,10)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(255,0,50)
outline.Thickness = 2
outline.Parent = open

close.MouseButton1Click:Connect(function()
    frame.Visible = false
    open.Visible = true
end)

open.MouseButton1Click:Connect(function()
    frame.Visible = true
    open.Visible = false
end)

--================================================
-- LEFT MENU
--================================================

local menu = Instance.new("Frame")
menu.Position = UDim2.fromOffset(10,50)
menu.Size = UDim2.fromOffset(130,255)
menu.BackgroundTransparency = 1
menu.Parent = frame

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(145,50)
content.Size = UDim2.new(1,-155,1,-60)
content.BackgroundColor3 = Color3.fromRGB(35,35,35)
content.BorderSizePixel = 0
content.Parent = frame

Instance.new("UICorner",content).CornerRadius =
    UDim.new(0,9)

local function button(parent,text,y,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-8,0,36)
    b.Position = UDim2.fromOffset(4,y)
    b.BackgroundColor3 = Color3.fromRGB(65,65,65)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.BorderSizePixel = 0
    b.Parent = parent

    Instance.new("UICorner",b).CornerRadius =
        UDim.new(0,6)

    b.MouseButton1Click:Connect(callback)
    return b
end

local function clear()
    for _,v in ipairs(content:GetChildren()) do
        v:Destroy()
    end
end

local function opt(text,y,callback)
    return button(content,text,y,callback)
end

--================================================
-- FLY SYSTEM
--================================================

local function stopFly()
    flyEnabled = false
    flyHeight = 0

    for _,v in ipairs(movers) do
        if v and v.Parent then
            v:Destroy()
        end
    end

    table.clear(movers)

    local char = player.Character
    local hum = char and
        char:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.PlatformStand = false
        hum:ChangeState(
            Enum.HumanoidStateType.GettingUp
        )
    end
end

local function startFly()
    stopFly()

    local char = player.Character
    local root = char and
        char:FindFirstChild("HumanoidRootPart")
    local hum = char and
        char:FindFirstChildOfClass("Humanoid")

    if not root or not hum then return end

    flyEnabled = true
    hum.PlatformStand = true

    local velocity = Instance.new("BodyVelocity")
    velocity.MaxForce = Vector3.new(1e9,1e9,1e9)
    velocity.Velocity = Vector3.zero
    velocity.Parent = root

    local gyro = Instance.new("BodyGyro")
    gyro.MaxTorque = Vector3.new(1e9,1e9,1e9)
    gyro.P = 10000
    gyro.Parent = root

    table.insert(movers,velocity)
    table.insert(movers,gyro)
end

RunService.RenderStepped:Connect(function()
    if not flyEnabled then return end

    local char = player.Character
    local root = char and
        char:FindFirstChild("HumanoidRootPart")
    local hum = char and
        char:FindFirstChildOfClass("Humanoid")

    if not root or not hum then
        stopFly()
        return
    end

    local velocity = movers[1]
    local gyro = movers[2]
    local camera = workspace.CurrentCamera

    if not velocity or not gyro then return end

    -- MOBILE ANALOG
    velocity.Velocity =
        hum.MoveDirection * flySpeed
        + Vector3.new(0,flyHeight * flySpeed,0)

    gyro.CFrame = CFrame.lookAt(
        root.Position,
        root.Position + camera.CFrame.LookVector
    )
end)

player.CharacterAdded:Connect(function()
    stopFly()
end)

--================================================
-- ESP PLAYER
--================================================

local function removeESP(plr)
    if espObjects[plr] then
        for _,obj in ipairs(espObjects[plr]) do
            if obj and obj.Parent then
                obj:Destroy()
            end
        end

        espObjects[plr] = nil
    end
end

local function addESP(plr)
    if plr == player or not espEnabled then return end

    removeESP(plr)

    local char = plr.Character
    if not char then return end

    local objects = {}

    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(255,0,0)
    highlight.OutlineColor = Color3.new(1,1,1)
    highlight.Adornee = char
    highlight.Parent = char

    table.insert(objects,highlight)

    local head = char:FindFirstChild("Head")

    if head then
        local bb = Instance.new("BillboardGui")
        bb.Size = UDim2.fromOffset(150,35)
        bb.StudsOffset = Vector3.new(0,2.5,0)
        bb.AlwaysOnTop = true
        bb.Adornee = head
        bb.Parent = head

        local label = Instance.new("TextLabel")
        label.Size = UDim2.fromScale(1,1)
        label.BackgroundTransparency = 1
        label.Text = plr.Name
        label.TextColor3 = Color3.new(1,1,1)
        label.TextStrokeTransparency = 0
        label.Font = Enum.Font.GothamBold
        label.TextSize = 14
        label.Parent = bb

        table.insert(objects,bb)
    end

    espObjects[plr] = objects
end

local function toggleESP()
    espEnabled = not espEnabled

    if espEnabled then
        for _,plr in ipairs(Players:GetPlayers()) do
            addESP(plr)
        end
    else
        for plr in pairs(espObjects) do
            removeESP(plr)
        end
    end
end

local function setupPlayer(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(1)
        if espEnabled then addESP(plr) end
    end)
end

for _,plr in ipairs(Players:GetPlayers()) do
    setupPlayer(plr)
end

Players.PlayerAdded:Connect(setupPlayer)
Players.PlayerRemoving:Connect(removeESP)

--================================================
-- MAIN GAME
--================================================

local function mainGame()
    clear()

    opt("FLY: "..(flyEnabled and "ON" or "OFF"),5,function()
        if flyEnabled then
            stopFly()
        else
            startFly()
        end
        mainGame()
    end)

    opt("SPEED: "..flySpeed,47,function()
        flySpeed = flySpeed + 10
        if flySpeed > 150 then flySpeed = 10 end
        mainGame()
    end)

    opt("FLY UP",89,function()
        flyHeight = 1
    end)

    opt("FLY DOWN",131,function()
        flyHeight = -1
    end)

    opt("FLY LEVEL",173,function()
        flyHeight = 0
    end)

    opt("ESP: "..(espEnabled and "ON" or "OFF"),215,function()
        toggleESP()
        mainGame()
    end)
end

--================================================
-- VISUAL AVATAR
--================================================

local function avatarMenu()
    clear()

    opt("KORBLOX VISUAL",10,function()
        warn("Korblox requires a valid avatar asset.")
    end)

    opt("HEADLESS VISUAL",55,function()
        warn("Headless requires a valid avatar asset.")
    end)

    opt("AVATAR INFO",100,function()
        warn("Avatar options are placeholders.")
    end)
end

--================================================
-- ANTI LAG / AFK
--================================================

local function antiMenu()
    clear()

    opt("REDUCE GRAPHICS",10,function()
        table.clear(savedGraphics)

        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000

        for _,obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") then
                savedGraphics[obj] = {
                    Material = obj.Material,
                    CastShadow = obj.CastShadow
                }

                obj.Material = Enum.Material.SmoothPlastic
                obj.CastShadow = false
            end
        end
    end)

    opt("RESTORE GRAPHICS",55,function()
        Lighting.GlobalShadows = true

        for obj,data in pairs(savedGraphics) do
            if obj and obj.Parent then
                obj.Material = data.Material
                obj.CastShadow = data.CastShadow
            end
        end

        table.clear(savedGraphics)
    end)

    opt("ANTI AFK INFO",100,function()
        warn("Use official AFK handling in your own game.")
    end)
end

--================================================
-- UI SETTINGS
--================================================

local function setColor(isBlack)
    blackMode = isBlack

    if blackMode then
        frame.BackgroundColor3 =
            Color3.fromRGB(20,20,20)

        content.BackgroundColor3 =
            Color3.fromRGB(35,35,35)

        title.TextColor3 =
            Color3.new(1,1,1)
    else
        frame.BackgroundColor3 =
            Color3.fromRGB(245,245,245)

        content.BackgroundColor3 =
            Color3.fromRGB(220,220,220)

        title.TextColor3 =
            Color3.fromRGB(0,0,0)
    end

    for _,obj in ipairs(menu:GetChildren()) do
        if obj:IsA("TextButton") then
            obj.BackgroundColor3 = blackMode
                and Color3.fromRGB(65,65,65)
                or Color3.fromRGB(190,190,190)

            obj.TextColor3 = blackMode
                and Color3.new(1,1,1)
                or Color3.new(0,0,0)
        end
    end
end

local function setSize(size)
    local sizes = {
        Small = {
            width = 360,
            height = 260
        },
        Medium = {
            width = 450,
            height = 320
        },
        Large = {
            width = 540,
            height = 380
        }
    }

    local s = sizes[size]
    if not s then return end

    frame.Size = UDim2.fromOffset(
        s.width,s.height
    )

    frame.Position = UDim2.new(
        0.5,-s.width/2,
        0.5,-s.height/2
    )

    -- Keep layout proportional
    menu.Size = UDim2.new(0,130,1,-60)

    content.Position = UDim2.fromOffset(145,50)
    content.Size = UDim2.new(1,-155,1,-60)
end

local function colorMenu()
    clear()

    opt("BLACK MODE",5,function()
        setColor(true)
        colorMenu()
    end)

    opt("WHITE MODE",45,function()
        setColor(false)
        colorMenu()
    end)

    opt("SIZE: SMALL",100,function()
        setSize("Small")
    end)

    opt("SIZE: MEDIUM",145,function()
        setSize("Medium")
    end)

    opt("SIZE: LARGE",190,function()
        setSize("Large")
    end)
end

--================================================
-- NAVIGATION
--================================================

button(menu,"MAIN GAME",0,mainGame)
button(menu,"VISUAL AVATAR",45,avatarMenu)
button(menu,"ANTI LAG / AFK",90,antiMenu)
button(menu,"UI SETTINGS",135,colorMenu)

--================================================
-- DRAG WINDOW
--================================================

local dragging = false
local dragStart
local startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

--================================================
-- START
--================================================

mainGame()

print("DAFFA HUB V2 LOADED")
