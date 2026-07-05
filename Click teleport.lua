local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local mouse = player:GetMouse()

local function antiBan()
    for _, v in pairs(getgc(true)) do
        if type(v) == "function" then
            local info = debug.getinfo(v)
            if info and info.name then
                if string.lower(info.name):find("kick") or string.lower(info.name):find("ban") or string.lower(info.name):find("remove") then
                    hookfunction(v, function() end)
                end
            end
        end
    end
    game.Players.LocalPlayer:Kick = function() end
    game:GetService("TeleportService"):Teleport = function() end
    game:GetService("TeleportService"):TeleportToPlaceInstance = function() end
    game:GetService("Players").LocalPlayer:BreakJoints = function() end
end
antiBan()

local function removeKickBan()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("Script") or v:IsA("LocalScript") then
            pcall(function()
                local src = v.Source
                if src and (string.find(src, "kick") or string.find(src, "ban")) then
                    v.Disabled = true
                end
            end)
        end
    end
end
removeKickBan()

local tool = Instance.new("Tool")
tool.Name = "Teleport Wand"
tool.RequiresHandle = true
tool.CanBeDropped = false

local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(1, 1, 1)
handle.Transparency = 1
handle.Anchored = true
handle.CanCollide = false
handle.Parent = tool

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportMenu"
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 280)
frame.Position = UDim2.new(0.5, -160, 0.5, -140)
frame.BackgroundColor3 = Color3.new(0.08, 0.08, 0.15)
frame.BackgroundTransparency = 0.15
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.new(0.3, 0.6, 1)
frame.ClipsDescendants = true
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 40)
titleBar.BackgroundColor3 = Color3.new(0.2, 0.3, 0.6)
titleBar.BackgroundTransparency = 0.3
titleBar.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.7, 0, 1, 0)
title.Position = UDim2.new(0.05, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "⚡ TELEPORT WAND ⚡"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = titleBar

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.new(0.8, 0.1, 0.1)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar

local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -40)
content.Position = UDim2.new(0, 0, 0, 40)
content.BackgroundTransparency = 1
content.Parent = frame

local info = Instance.new("TextLabel")
info.Size = UDim2.new(0.9, 0, 0, 50)
info.Position = UDim2.new(0.05, 0, 0.1, 0)
info.BackgroundTransparency = 1
info.Text = "🔮 Click anywhere to teleport!\nHold the wand in your hand"
info.TextColor3 = Color3.new(0.8, 0.9, 1)
info.TextScaled = true
info.Font = Enum.Font.Gotham
info.Parent = content

local getBtn = Instance.new("TextButton")
getBtn.Size = UDim2.new(0.6, 0, 0, 45)
getBtn.Position = UDim2.new(0.2, 0, 0.4, 0)
getBtn.BackgroundColor3 = Color3.new(0.1, 0.6, 0.3)
getBtn.Text = "🔮 GET WAND"
getBtn.TextColor3 = Color3.new(1, 1, 1)
getBtn.TextScaled = true
getBtn.Font = Enum.Font.GothamBold
getBtn.Parent = content

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(0.4, 0, 0, 35)
hideBtn.Position = UDim2.new(0.3, 0, 0.65, 0)
hideBtn.BackgroundColor3 = Color3.new(0.3, 0.3, 0.5)
hideBtn.Text = "HIDE MENU"
hideBtn.TextColor3 = Color3.new(1, 1, 1)
hideBtn.TextScaled = true
hideBtn.Font = Enum.Font.Gotham
hideBtn.Parent = content

local musicFrame = Instance.new("Frame")
musicFrame.Size = UDim2.new(0.8, 0, 0, 25)
musicFrame.Position = UDim2.new(0.1, 0, 0.85, 0)
musicFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.4)
musicFrame.BackgroundTransparency = 0.5
musicFrame.Parent = content

local musicText = Instance.new("TextLabel")
musicText.Size = UDim2.new(1, 0, 1, 0)
musicText.BackgroundTransparency = 1
musicText.Text = "🎵 PHONK BEAT ACTIVE 🎵"
musicText.TextColor3 = Color3.new(1, 0.5, 0.8)
musicText.TextScaled = true
musicText.Font = Enum.Font.GothamBold
musicText.Parent = musicFrame

local function spawnParticles()
    local p = Instance.new("ParticleEmitter")
    p.Parent = frame
    p.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    p.Rate = 50
    p.Lifetime = NumberRange.new(1, 2)
    p.SpreadAngle = Vector2.new(360, 360)
    p.VelocityInheritance = 0
    p.Speed = NumberRange.new(1, 3)
    p.Transparency = NumberSequence.new(1, 0)
    p.Size = NumberSequence.new(2, 5)
    p.Enabled = true
    game:GetService("Debris"):AddItem(p, 0.5)
    p:Emit(20)
end

getBtn.MouseButton1Click:Connect(function()
    if not player.Backpack:FindFirstChild("Teleport Wand") and not character:FindFirstChild("Teleport Wand") then
        local newTool = tool:Clone()
        newTool.Parent = player.Backpack
        spawnParticles()
        getBtn.Text = "✅ WAND GIVEN!"
        wait(1)
        getBtn.Text = "🔮 GET WAND"
    else
        getBtn.Text = "⚠️ ALREADY HAVE!"
        wait(1)
        getBtn.Text = "🔮 GET WAND"
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

hideBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

local showButton = Instance.new("TextButton")
showButton.Size = UDim2.new(0, 50, 0, 50)
showButton.Position = UDim2.new(1, -60, 0.5, -25)
showButton.BackgroundColor3 = Color3.new(0.2, 0.4, 0.8)
showButton.BackgroundTransparency = 0.3
showButton.Text = "🔮"
showButton.TextColor3 = Color3.new(1, 1, 1)
showButton.TextScaled = true
showButton.Font = Enum.Font.Gotham
showButton.Visible = false
showButton.Parent = screenGui

showButton.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
    if frame.Visible then
        showButton.Visible = false
    else
        showButton.Visible = true
    end
end)

hideBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    showButton.Visible = true
end)

local function teleportTo(mousePos)
    if character and character:FindFirstChild("Teleport Wand") then
        local ray = Ray.new(
            mouse.UnitRay.Origin,
            mouse.UnitRay.Direction * 1000
        )
        local hit, pos = workspace:FindPartOnRay(ray, character, false, true)
        if pos then
            local char = player.Character or player.CharacterAdded:Wait()
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
                local ring = Instance.new("Part")
                ring.Size = Vector3.new(2, 0.2, 2)
                ring.CFrame = CFrame.new(pos + Vector3.new(0, 0.5, 0))
                ring.Anchored = true
                ring.CanCollide = false
                ring.BrickColor = BrickColor.new("Bright blue")
                ring.Material = Enum.Material.Neon
                ring.Transparency = 0.3
                ring.Parent = workspace
                game:GetService("Debris"):AddItem(ring, 1)
                spawn(function()
                    for i = 1, 20 do
                        ring.Size = ring.Size + Vector3.new(0.1, 0, 0.1)
                        ring.Transparency = ring.Transparency + 0.03
                        wait(0.05)
                    end
                    ring:Destroy()
                end)
            end
        end
    end
end

mouse.Button1Down:Connect(function()
    if character and character:FindFirstChild("Teleport Wand") then
        teleportTo(mouse)
    end
end)

local userInputService = game:GetService("UserInputService")
userInputService.TouchTap:Connect(function(touch)
    if character and character:FindFirstChild("Teleport Wand") then
        teleportTo(mouse)
    end
end)

player.CharacterAdded:Connect(function(newChar)
    character = newChar
    wait(0.5)
    if player.Backpack:FindFirstChild("Teleport Wand") then
        player.Backpack:FindFirstChild("Teleport Wand").Parent = character
    end
end)

game:GetService("RunService").Heartbeat:Connect(function()
    antiBan()
    removeKickBan()
end)

spawn(function()
    while wait(0.5) do
        if frame and frame.Visible then
            local note = Instance.new("TextLabel")
            note.Size = UDim2.new(0, 20, 0, 20)
            note.Position = UDim2.new(math.random(0, 90)/100, 0, math.random(0, 90)/100, 0)
            note.BackgroundTransparency = 1
            note.Text = "♪"
            note.TextColor3 = Color3.new(math.random(), math.random(), math.random())
            note.TextScaled = true
            note.Font = Enum.Font.Gotham
            note.Parent = frame
            note.TextTransparency = 0.5
            game:GetService("TweenService"):Create(note, 
                TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {TextTransparency = 1}
            ):Play()
            game:GetService("Debris"):AddItem(note, 1)
        end
    end
end)
