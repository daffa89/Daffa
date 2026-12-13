
--========================================
--             DAFFA HUB FULL
--          Roblox Studio LocalScript
--========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DaffaHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

-- DRAG
local function makeDraggable(obj, handle)
    local dragging = false
    local startPos, startInput

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startInput = input.Position
            startPos = obj.Position
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - startInput
            obj.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- LOGO D
local logo = Instance.new("TextButton")
logo.Size = UDim2.fromOffset(48,48)
logo.Position = UDim2.new(0,20,0.5,0)
logo.BackgroundColor3 = Color3.new(1,1,1)
logo.Text = "D"
logo.TextColor3 = Color3.new(0,0,0)
logo.TextSize = 30
logo.Font = Enum.Font.GothamBold
logo.Parent = gui
corner(logo,10)
makeDraggable(logo,logo)

-- MAIN MENU
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300,390)
frame.Position = UDim2.new(0.5,-150,0.5,-195)
frame.BackgroundColor3 = Color3.fromRGB(255,255,255)
frame.Visible = false
frame.Parent = gui
corner(frame,12)

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1,0,0,45)
header.BackgroundColor3 = Color3.fromRGB(235,235,235)
header.Parent = frame
corner(header,10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-45,1,0)
title.BackgroundTransparency = 1
title.Text = "DAFFA HUB"
title.TextColor3 = Color3.new(0,0,0)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35,35)
close.Position = UDim2.new(1,-40,0,5)
close.BackgroundColor3 = Color3.new(0,0,0)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.TextSize = 18
close.Parent = header
corner(close,8)

makeDraggable(frame,header)

logo.Activated:Connect(function()
    frame.Visible = not frame.Visible
end)

close.Activated:Connect(function()
    frame.Visible = false
end)

-- SCROLLING MENU
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1,-10,1,-55)
scroll.Position = UDim2.fromOffset(5,50)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0,0,0,360)
scroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0,8)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0,5)
padding.Parent = scroll

-- BUTTON CREATOR
local function makeButton(name)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,40)
    b.BackgroundColor3 = Color3.fromRGB(230,230,230)
    b.TextColor3 = Color3.new(0,0,0)
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Text = name .. ": OFF"
    b.Parent = scroll
    corner(b,8)
    return b
end

local function updateButton(b,name,state)
    b.Text = name .. (state and ": ON" or ": OFF")
    b.BackgroundColor3 = state
        and Color3.fromRGB(180,255,180)
        or Color3.fromRGB(230,230,230)
end

-- ANTI AFK STATUS
local afkButton = makeButton("ANTI AFK")

afkButton.Activated:Connect(function()
    afkButton.Text = "ANTI AFK: NOT AVAILABLE"
    warn("Roblox client idle disconnect cannot reliably be disabled.")
end)

-- ESP
local espEnabled = false
local highlights = {}

local function addESP(target)
    if target == player or not espEnabled then return end
    if not target.Character then return end

    if highlights[target] then
        highlights[target]:Destroy()
    end

    local h = Instance.new("Highlight")
    h.Name = "DaffaESP"
    h.Adornee = target.Character
    h.FillColor = Color3.fromRGB(255,0,0)
    h.OutlineColor = Color3.new(1,1,1)
    h.FillTransparency = 0.5
    h.Parent = gui

    highlights[target] = h
end

local espButton = makeButton("ESP")

espButton.Activated:Connect(function()
    espEnabled = not espEnabled
    updateButton(espButton,"ESP",espEnabled)

    if espEnabled then
        for _,target in ipairs(Players:GetPlayers()) do
            addESP(target)
        end
    else
        for _,h in pairs(highlights) do
            h:Destroy()
        end
        table.clear(highlights)
    end
end)

local function connectPlayer(target)
    if target == player then return end

    target.CharacterAdded:Connect(function()
        task.wait(1)
        if espEnabled then
            addESP(target)
        end
    end)
end

for _,target in ipairs(Players:GetPlayers()) do
    connectPlayer(target)
end

Players.PlayerAdded:Connect(connectPlayer)

Players.PlayerRemoving:Connect(function(target)
    if highlights[target] then
        highlights[target]:Destroy()
        highlights[target] = nil
    end
end)

-- FLY
local flying = false
local flySpeed = 50
local velocity, gyro, flyConnection

local flyButton = makeButton("FLY")

-- SPEED
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(1,-20,0,38)
speedBox.BackgroundColor3 = Color3.fromRGB(230,230,230)
speedBox.TextColor3 = Color3.new(0,0,0)
speedBox.Text = "50"
speedBox.PlaceholderText = "Fly Speed 1-200"
speedBox.TextSize = 15
speedBox.Font = Enum.Font.GothamBold
speedBox.ClearTextOnFocus = false
speedBox.Parent = scroll
corner(speedBox,8)

speedBox.FocusLost:Connect(function()
    local n = tonumber(speedBox.Text)
    if n then
        flySpeed = math.clamp(n,1,200)
    end
    speedBox.Text = tostring(flySpeed)
end)

-- MOBILE BUTTONS
local mobile = Instance.new("Frame")
mobile.Size = UDim2.fromOffset(190,170)
mobile.Position = UDim2.new(1,-205,1,-190)
mobile.BackgroundTransparency = 1
mobile.Visible = false
mobile.Parent = gui

local touchMove = {
    W=false,A=false,S=false,D=false,
    UP=false,DOWN=false
}

local function touchButton(text,x,y,key)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(55,45)
    b.Position = UDim2.fromOffset(x,y)
    b.BackgroundColor3 = Color3.new(1,1,1)
    b.TextColor3 = Color3.new(0,0,0)
    b.Text = text
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Parent = mobile
    corner(b,9)

    b.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            touchMove[key] = true
        end
    end)

    b.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            touchMove[key] = false
        end
    end)
end

touchButton("▲",67,0,"W")
touchButton("◀",8,48,"A")
touchButton("▼",67,48,"S")
touchButton("▶",126,48,"D")
touchButton("NAIK",8,105,"UP")
touchButton("TURUN",126,105,"DOWN")

-- STOP FLY
local function stopFly()
    flying = false
    mobile.Visible = false

    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end

    if velocity then
        velocity:Destroy()
        velocity = nil
    end

    if gyro then
        gyro:Destroy()
        gyro = nil
    end

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.PlatformStand = false
    end

    for key in pairs(touchMove) do
        touchMove[key] = false
    end

    updateButton(flyButton,"FLY",false)
end

-- START FLY
local function startFly()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if not root or not hum then return end

    flying = true
    hum.PlatformStand = true
    mobile.Visible = UIS.TouchEnabled

    velocity = Instance.new("BodyVelocity")
    velocity.MaxForce = Vector3.new(1e6,1e6,1e6)
    velocity.Velocity = Vector3.zero
    velocity.Parent = root

    gyro = Instance.new("BodyGyro")
    gyro.MaxTorque = Vector3.new(1e6,1e6,1e6)
    gyro.P = 10000
    gyro.Parent = root

    flyConnection = RunService.RenderStepped:Connect(function()
        if not root.Parent then
            stopFly()
            return
        end

        local cf = workspace.CurrentCamera.CFrame
        local move = Vector3.zero

        if UIS:IsKeyDown(Enum.KeyCode.W) or touchMove.W then
            move += cf.LookVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.S) or touchMove.S then
            move -= cf.LookVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.A) or touchMove.A then
            move -= cf.RightVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.D) or touchMove.D then
            move += cf.RightVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.Space) or touchMove.UP then
            move += Vector3.yAxis
        end

        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or touchMove.DOWN then
            move -= Vector3.yAxis
        end

        velocity.Velocity = move.Magnitude > 0
            and move.Unit * flySpeed
            or Vector3.zero

        gyro.CFrame = cf
    end)

    updateButton(flyButton,"FLY",true)
end

flyButton.Activated:Connect(function()
    if flying then
        stopFly()
    else
        startFly()
    end
end)

player.CharacterAdded:Connect(function()
    stopFly()
end)

-- LOW GRAPHIC
local lowGraphic = false
local saved = {}
local addedConnection

local function saveProperty(obj,prop,value)
    local ok,original = pcall(function()
        return obj[prop]
    end)

    if not ok then return end

    if not saved[obj] then
        saved[obj] = {}
    end

    if saved[obj][prop] == nil then
        saved[obj][prop] = original
    end

    pcall(function()
        obj[prop] = value
    end)
end

local function optimize(obj)
    if not lowGraphic then return end

    if obj:IsA("BasePart") then
        saveProperty(obj,"Material",Enum.Material.Plastic)
        saveProperty(obj,"Reflectance",0)
        saveProperty(obj,"CastShadow",false)

    elseif obj:IsA("ParticleEmitter")
    or obj:IsA("Trail")
    or obj:IsA("Beam")
    or obj:IsA("Fire")
    or obj:IsA("Smoke")
    or obj:IsA("Sparkles")
    or obj:IsA("PostEffect") then

        saveProperty(obj,"Enabled",false)
    end
end

local lowButton = makeButton("LOW GRAPHIC")

lowButton.Activated:Connect(function()
    lowGraphic = not lowGraphic
    updateButton(lowButton,"LOW GRAPHIC",lowGraphic)

    if lowGraphic then
        saveProperty(Lighting,"GlobalShadows",false)

        for _,obj in ipairs(workspace:GetDescendants()) do
            optimize(obj)
        end

        addedConnection = workspace.DescendantAdded:Connect(optimize)
    else
        if addedConnection then
            addedConnection:Disconnect()
            addedConnection = nil
        end

        for obj,properties in pairs(saved) do
            for prop,original in pairs(properties) do
                pcall(function()
                    obj[prop] = original
                end)
            end
        end

        table.clear(saved)
    end
end)

print("DAFFA HUB LOADED")
