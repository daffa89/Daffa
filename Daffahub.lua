
--==================================
--          DAFFA HUB
--==================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DaffaHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

-- DRAG FUNCTION
local function drag(obj, handle)
    local dragging = false
    local startPos
    local startInput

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

-- MAIN FRAME
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290,350)
frame.Position = UDim2.new(0.5,-145,0.5,-175)
frame.BackgroundColor3 = Color3.new(1,1,1)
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

drag(logo,logo)
drag(frame,header)

logo.Activated:Connect(function()
    frame.Visible = not frame.Visible
end)

close.Activated:Connect(function()
    frame.Visible = false
end)

-- BUTTON CREATOR
local function createButton(name,y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-30,0,38)
    b.Position = UDim2.fromOffset(15,y)
    b.BackgroundColor3 = Color3.fromRGB(230,230,230)
    b.TextColor3 = Color3.new(0,0,0)
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Text = name .. ": OFF"
    b.Parent = frame
    corner(b,8)
    return b
end

local function updateButton(b,name,state)
    b.Text = name .. ": " .. (state and "ON" or "OFF")
    b.BackgroundColor3 = state
        and Color3.fromRGB(180,255,180)
        or Color3.fromRGB(230,230,230)
end

-- ANTI AFK
local antiAFK = false
local afkButton = createButton("ANTI AFK",55)

afkButton.Activated:Connect(function()
    antiAFK = not antiAFK
    updateButton(afkButton,"ANTI AFK",antiAFK)
    print("Anti AFK setting:",antiAFK)
end)

-- ESP
local espEnabled = false
local espButton = createButton("ESP",100)
local highlights = {}

local function addESP(target)
    if target == player then return end
    if not espEnabled then return end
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

local function clearESP()
    for _,h in pairs(highlights) do
        h:Destroy()
    end
    table.clear(highlights)
end

espButton.Activated:Connect(function()
    espEnabled = not espEnabled
    updateButton(espButton,"ESP",espEnabled)

    if espEnabled then
        for _,target in ipairs(Players:GetPlayers()) do
            addESP(target)
        end
    else
        clearESP()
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
local flyButton = createButton("FLY",145)

-- SPEED INPUT
local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(1,-30,0,38)
speedBox.Position = UDim2.fromOffset(15,190)
speedBox.BackgroundColor3 = Color3.fromRGB(230,230,230)
speedBox.TextColor3 = Color3.new(0,0,0)
speedBox.Text = "50"
speedBox.PlaceholderText = "Fly Speed"
speedBox.TextSize = 15
speedBox.Font = Enum.Font.GothamBold
speedBox.ClearTextOnFocus = false
speedBox.Parent = frame
corner(speedBox,8)

speedBox.FocusLost:Connect(function()
    local n = tonumber(speedBox.Text)
    if n then
        flySpeed = math.clamp(n,1,200)
    end
    speedBox.Text = tostring(flySpeed)
end)

-- FLY CONTROLS
local help = Instance.new("TextLabel")
help.Size = UDim2.new(1,-30,0,90)
help.Position = UDim2.fromOffset(15,235)
help.BackgroundTransparency = 1
help.TextColor3 = Color3.new(0,0,0)
help.TextSize = 13
help.Font = Enum.Font.Gotham
help.TextWrapped = true
help.Text = "FLY CONTROLS (PC)\nW A S D = Move\nSPACE = Up | CTRL = Down"
help.Parent = frame

local velocity
local gyro
local flyConnection

local function stopFly()
    flying = false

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

    local character = player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.PlatformStand = false
    end

    updateButton(flyButton,"FLY",false)
end

local function startFly()
    local character = player.Character
    local root = character and
        character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    if not root or not humanoid then return end

    flying = true
    humanoid.PlatformStand = true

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

        local cam = workspace.CurrentCamera
        local cf = cam.CFrame
        local move = Vector3.zero

        if UIS:IsKeyDown(Enum.KeyCode.W) then
            move += cf.LookVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.S) then
            move -= cf.LookVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.A) then
            move -= cf.RightVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.D) then
            move += cf.RightVector
        end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then
            move += Vector3.yAxis
        end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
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

print("DAFFA HUB LOADED")
