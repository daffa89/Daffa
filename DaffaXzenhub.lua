
--====================================================
-- MAIN GAME MENU
--====================================================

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

    opt("ESP: "..(espEnabled and "ON" or "OFF"),48,function()
        toggleESP()
        mainGame()
    end)

    opt("INFINITY JUMP: "..(infiniteJumpEnabled and "ON" or "OFF"),91,function()
        infiniteJumpEnabled = not infiniteJumpEnabled
        mainGame()
    end)

    createSlider("FLY SPEED",145,flySpeed,function(value)
        flySpeed = value
    end)

    createSlider("WALKSPEED",205,walkSpeed,function(value)
        setWalkSpeed(value)
    end)
end

--====================================================
-- VISUAL AVATAR MENU
--====================================================

local function avatarMenu()
    clear()

    opt("KORBLOX: "..(korbloxEnabled and "ON" or "OFF"),10,function()
        korbloxEnabled = not korbloxEnabled
        KorbloxEvent:FireServer(korbloxEnabled)
        avatarMenu()
    end)

    opt("HEADLESS: "..(headlessEnabled and "ON" or "OFF"),55,function()
        headlessEnabled = not headlessEnabled
        applyAvatarVisual()
        avatarMenu()
    end)

    opt("RESET AVATAR",100,function()
        korbloxEnabled = false
        headlessEnabled = false

        KorbloxEvent:FireServer(false)
        restoreVisuals()
        avatarMenu()
    end)
end

--====================================================
-- ANTI LAG / AFK MENU
--====================================================

local function antiMenu()
    clear()

    opt("ANTI LAG: "..(antiLagEnabled and "ON" or "OFF"),10,function()
        if antiLagEnabled then
            disableAntiLag()
        else
            enableAntiLag()
        end
        antiMenu()
    end)

    opt("RESTORE GRAPHICS",55,function()
        disableAntiLag()
        antiMenu()
    end)

    opt("ANTI AFK INFO",100,function()
        warn("For your own Roblox game, implement AFK handling using server-side systems.")
    end)
end

--====================================================
-- UI SETTINGS
--====================================================

local function setColor(isBlack)
    blackMode = isBlack

    if blackMode then
        frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
        content.BackgroundColor3 = Color3.fromRGB(35,35,35)
        title.TextColor3 = Color3.new(1,1,1)
    else
        frame.BackgroundColor3 = Color3.fromRGB(245,245,245)
        content.BackgroundColor3 = Color3.fromRGB(220,220,220)
        title.TextColor3 = Color3.new(0,0,0)
    end

    for _,obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("TextButton") and obj ~= close and obj ~= open then
            if blackMode then
                obj.BackgroundColor3 = Color3.fromRGB(65,65,65)
                obj.TextColor3 = Color3.new(1,1,1)
            else
                obj.BackgroundColor3 = Color3.fromRGB(190,190,190)
                obj.TextColor3 = Color3.new(0,0,0)
            end
        end
    end
end

local function setSize(size)
    local sizes = {
        Small = {400,300},
        Medium = {450,360},
        Large = {540,420}
    }

    local s = sizes[size]
    if not s then return end

    frame.Size = UDim2.fromOffset(s[1],s[2])
    frame.Position = UDim2.new(0.5,-s[1]/2,0.5,-s[2]/2)

    menu.Size = UDim2.fromOffset(130,s[2]-65)
    content.Position = UDim2.fromOffset(145,50)
    content.Size = UDim2.new(1,-155,1,-60)
end

local function colorMenu()
    clear()

    opt("BLACK MODE",5,function()
        setColor(true)
        colorMenu()
    end)

    opt("WHITE MODE",48,function()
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

--====================================================
-- NAVIGATION
--====================================================

button(menu,"MAIN GAME",0,mainGame)
button(menu,"VISUAL AVATAR",45,avatarMenu)
button(menu,"ANTI LAG / AFK",90,antiMenu)
button(menu,"UI SETTINGS",135,colorMenu)

--====================================================
-- DRAG WINDOW
--====================================================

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

--====================================================
-- CHARACTER RESPAWN
--====================================================

player.CharacterAdded:Connect(function()
    stopFly()
    table.clear(savedVisuals)

    task.wait(1)

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.WalkSpeed = walkSpeed
    end

    applyAvatarVisual()

    if korbloxEnabled then
        KorbloxEvent:FireServer(true)
    end
end)

--====================================================
-- START
--====================================================

mainGame()
print("DAFFA HUB V4 LOADED")

--====================================================
-- MAIN GAME MENU
--====================================================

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

    opt("ESP: "..(espEnabled and "ON" or "OFF"),48,function()
        toggleESP()
        mainGame()
    end)

    opt("INFINITY JUMP: "..(infiniteJumpEnabled and "ON" or "OFF"),91,function()
        infiniteJumpEnabled = not infiniteJumpEnabled
        mainGame()
    end)

    createSlider("FLY SPEED",145,flySpeed,function(value)
        flySpeed = value
    end)

    createSlider("WALKSPEED",205,walkSpeed,function(value)
        setWalkSpeed(value)
    end)
end

--====================================================
-- VISUAL AVATAR MENU
--====================================================

local function avatarMenu()
    clear()

    opt("KORBLOX: "..(korbloxEnabled and "ON" or "OFF"),10,function()
        korbloxEnabled = not korbloxEnabled
        KorbloxEvent:FireServer(korbloxEnabled)
        avatarMenu()
    end)

    opt("HEADLESS: "..(headlessEnabled and "ON" or "OFF"),55,function()
        headlessEnabled = not headlessEnabled
        applyAvatarVisual()
        avatarMenu()
    end)

    opt("RESET AVATAR",100,function()
        korbloxEnabled = false
        headlessEnabled = false

        KorbloxEvent:FireServer(false)
        restoreVisuals()
        avatarMenu()
    end)
end

--====================================================
-- ANTI LAG / AFK MENU
--====================================================

local function antiMenu()
    clear()

    opt("ANTI LAG: "..(antiLagEnabled and "ON" or "OFF"),10,function()
        if antiLagEnabled then
            disableAntiLag()
        else
            enableAntiLag()
        end
        antiMenu()
    end)

    opt("RESTORE GRAPHICS",55,function()
        disableAntiLag()
        antiMenu()
    end)

    opt("ANTI AFK INFO",100,function()
        warn("For your own Roblox game, implement AFK handling using server-side systems.")
    end)
end

--====================================================
-- UI SETTINGS
--====================================================

local function setColor(isBlack)
    blackMode = isBlack

    if blackMode then
        frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
        content.BackgroundColor3 = Color3.fromRGB(35,35,35)
        title.TextColor3 = Color3.new(1,1,1)
    else
        frame.BackgroundColor3 = Color3.fromRGB(245,245,245)
        content.BackgroundColor3 = Color3.fromRGB(220,220,220)
        title.TextColor3 = Color3.new(0,0,0)
    end

    for _,obj in ipairs(gui:GetDescendants()) do
        if obj:IsA("TextButton") and obj ~= close and obj ~= open then
            if blackMode then
                obj.BackgroundColor3 = Color3.fromRGB(65,65,65)
                obj.TextColor3 = Color3.new(1,1,1)
            else
                obj.BackgroundColor3 = Color3.fromRGB(190,190,190)
                obj.TextColor3 = Color3.new(0,0,0)
            end
        end
    end
end

local function setSize(size)
    local sizes = {
        Small = {400,300},
        Medium = {450,360},
        Large = {540,420}
    }

    local s = sizes[size]
    if not s then return end

    frame.Size = UDim2.fromOffset(s[1],s[2])
    frame.Position = UDim2.new(0.5,-s[1]/2,0.5,-s[2]/2)

    menu.Size = UDim2.fromOffset(130,s[2]-65)
    content.Position = UDim2.fromOffset(145,50)
    content.Size = UDim2.new(1,-155,1,-60)
end

local function colorMenu()
    clear()

    opt("BLACK MODE",5,function()
        setColor(true)
        colorMenu()
    end)

    opt("WHITE MODE",48,function()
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

--====================================================
-- NAVIGATION
--====================================================

button(menu,"MAIN GAME",0,mainGame)
button(menu,"VISUAL AVATAR",45,avatarMenu)
button(menu,"ANTI LAG / AFK",90,antiMenu)
button(menu,"UI SETTINGS",135,colorMenu)

--====================================================
-- DRAG WINDOW
--====================================================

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

--====================================================
-- CHARACTER RESPAWN
--====================================================

player.CharacterAdded:Connect(function()
    stopFly()
    table.clear(savedVisuals)

    task.wait(1)

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        hum.WalkSpeed = walkSpeed
    end

    applyAvatarVisual()

    if korbloxEnabled then
        KorbloxEvent:FireServer(true)
    end
end)

--====================================================
-- START
--====================================================

mainGame()
print("DAFFA HUB V4 LOADED")

