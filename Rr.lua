 beats strict anti-cheats
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")

-- Godmode
spawn(function()
    while task.wait() do
        hum.MaxHealth = 999999
        hum.Health = 999999
    end
end)

_G.BasePos = _G.BasePos or nil

-- Ugly draggable GUI
local sg = Instance.new("ScreenGui", game.CoreGui)
local f = Instance.new("Frame", sg)
f.Size = UDim2.new(0,220,0,140)
f.Position = UDim2.new(0.15,0,0.3,0)
f.BackgroundColor3 = Color3.fromRGB(35,35,35)
f.BorderColor3 = Color3.fromRGB(255,0,255)
f.BorderSizePixel = 4
f.Active = true
f.Draggable = true

local title = Instance.new("TextLabel", f)
title.Size = UDim2.new(1,0,0,30); title.Text = "1 STUD TP (PERFECT)"
title.BackgroundTransparency = 1; title.TextColor3 = Color3.fromRGB(255,80,80)
title.Font = Enum.Font.Arcade; title.TextSize = 19

local save = Instance.new("TextButton", f)
save.Size = UDim2.new(0,180,0,40); save.Position = UDim2.new(0,20,0,40)
save.Text = "SAVE LOCATION"; save.BackgroundColor3 = Color3.fromRGB(0,220,0)
save.Font = Enum.Font.Code; save.TextSize = 22

local goto = Instance.new("TextButton", f)
goto.Size = UDim2.new(0,180,0,40); goto.Position = UDim2.new(0,20,0,90)
goto.Text = "GOTO BASE"; goto.BackgroundColor3 = Color3.fromRGB(220,0,0)
goto.Font = Enum.Font.Code; goto.TextSize = 22

save.MouseButton1Click:Connect(function()
    _G.BasePos = root.Position
    save.Text = "SAVED!"
    task.wait(1)
    save.Text = "SAVE LOCATION"
end)

-- PERFECT SPEED: 0.05 sec per stud = 20 studs/sec (5 sec cross-map, no tp back)
goto.MouseButton1Click:Connect(function()
    if not _G.BasePos then
        goto.Text = "NO BASE!"
        task.wait(1)
        goto.Text = "GOTO BASE"
        return
    end

    spawn(function()
        goto.Text = "MOVING..."
        local dist = (root.Position - _G.BasePos).Magnitude
        local steps = math.ceil(dist)
        
        for i = 1, steps do
            if (root.Position - _G.BasePos).Magnitude <= 1.5 then break end
            local dir = (_G.BasePos - root.Position).unit
            root.CFrame = root.CFrame + dir * 1
            task.wait(0.05)  -- ← PERFECT SPEED
        end
        
        root.CFrame = CFrame.new(_G.BasePos)
        goto.Text = "ARRIVED!"
        task.wait(1)
        goto.Text = "GOTO BASE"
    end)
end)

