-- ==========================================
-- xxtt FPS HUB - DRAGGABLE & FIXED UI
-- MADE BY @AYE10KUALT
-- ==========================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:FindFirstChild("Humanoid")
local RootPart = Character:FindFirstChild("HumanoidRootPart")

-- Wait for character to fully load
if not RootPart then
    Character.ChildAdded:Wait()
    RootPart = Character:FindFirstChild("HumanoidRootPart")
end

-- ==========================================
-- UI SETUP
-- ==========================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "xxttHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 250, 0, 300)
MainFrame.Position = UDim2.new(0.5, -125, 0.1, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

-- Header (Rainbow Border)
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderLabel = Instance.new("TextLabel")
HeaderLabel.Name = "HeaderLabel"
HeaderLabel.Size = UDim2.new(1, 0, 1, 0)
HeaderLabel.BackgroundTransparency = 1
HeaderLabel.Text = "xxtt FPS HUB"
HeaderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
HeaderLabel.TextSize = 18
HeaderLabel.Font = Enum.Font.GothamBold
HeaderLabel.Parent = Header

-- Subtitle Label
local SubLabel = Instance.new("TextLabel")
SubLabel.Name = "SubLabel"
SubLabel.Size = UDim2.new(1, 0, 0, 20)
SubLabel.Position = UDim2.new(0, 0, 1, 0)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "MADE BY @AYE10KUALT"
SubLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
SubLabel.TextSize = 12
SubLabel.Font = Enum.Font.GothamSemibold
SubLabel.Parent = MainFrame

-- Content Frame (Where buttons go)
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, 0, 1, -60)
ContentFrame.Position = UDim2.new(0, 0, 0, 40)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- Minimize Button
local MinBtn = Instance.new("TextButton")
MinBtn.Name = "MinBtn"
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -35, 0, 5)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 18
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = Header

-- ==========================================
-- DRAGGABLE LOGIC
-- ==========================================

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(
        MainFrame.Position.X.Scale,
        MainFrame.Position.X.Offset + delta.X,
        MainFrame.Position.Y.Scale,
        MainFrame.Position.Y.Offset + delta.Y
    )
end

MainInput.InputBegan:Connect(function(input, gameProcessed)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

MainInput.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

MainInput.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

DragMouse.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
        if dragging then
            update(dragInput)
        end
    end
end)

DragMouse.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

DragMouse.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ==========================================
-- BUTTON CREATION FUNCTION
-- ==========================================

function CreateButton(name, positionY, action)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Size = UDim2.new(1, -20, 0, 40)
    btn.Position = UDim2.new(0, 10, 0, positionY)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.Font = Enum.Font.GothamBold
    btn.Parent = ContentFrame
    
    -- Hover effect
    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end)
    
    btn.MouseButton1Click:Connect(action)
    return btn
end

-- ==========================================
-- FEATURES & LOGIC
-- ==========================================

local FlyEnabled = false
local SpeedHacked = false
local AimbotEnabled = false

-- Helper to update button colors based on state
function UpdateButtonState(btn, isActive)
    if isActive then
        btn.BackgroundColor3 = Color3.fromRGB(0, 150, 255) -- Blue when ON
        btn.Text = btn.Name .. " [ON]"
    else
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40) -- Dark when OFF
        btn.Text = btn.Name .. " [OFF]"
    end
end

-- 1. FLY BUTTON
local FlyBtn = CreateButton("Fly", 10, function()
    FlyEnabled = not FlyEnabled
    UpdateButtonState(FlyBtn, FlyEnabled)
end)

-- 2. SPEED HACK BUTTON
local SpeedBtn = CreateButton("Speed Hack", 60, function()
    SpeedHacked = not SpeedHacked
    UpdateButtonState(SpeedBtn, SpeedHacked)
end)

-- 3. AIMBOT BUTTON
local AimBtn = CreateButton("Aimbot", 110, function()
    AimbotEnabled = not AimbotEnabled
    UpdateButtonState(AimBtn, AimbotEnabled)
end)

-- 4. MINIMIZE / MAXIMIZE LOGIC (FIXED)
local IsMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    IsMinimized = not IsMinimized
    if IsMinimized then
        -- Hide everything except header
        MainFrame.Size = UDim2.new(0, 250, 0, 40)
        ContentFrame.Visible = false
        SubLabel.Visible = false
        Header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        HeaderLabel.Text = "xxtt FPS HUB"
    else
        -- Show everything
        MainFrame.Size = UDim2.new(0, 250, 0, 300)
        ContentFrame.Visible = true
        SubLabel.Visible = true
        Header.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        HeaderLabel.Text = "xxtt FPS HUB"
    end
end)

-- ==========================================
-- GAME LOOP (THE POWER)
-- ==========================================

spawn(function()
    while true do
        wait(0.1)
        
        if RootPart and Humanoid then
            -- FLy Logic
            if FlyEnabled then
                local BodyVelocity = RootPart:FindFirstChild("BodyVelocity") or Instance.new("BodyVelocity")
                BodyVelocity.Name = "xxtt_Fly"
                BodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
                BodyVelocity.Velocity = Mouse.Hit.LookVector * 50
                BodyVelocity.Parent = RootPart
            else
                local BodyVelocity = RootPart:FindFirstChild("xxtt_Fly")
                if BodyVelocity then BodyVelocity:Destroy() end
            end
            
            -- SPEED HACK Logic
            if SpeedHacked then
                Humanoid.WalkSpeed = 50 -- Fast run
            else
                Humanoid.WalkSpeed = 16 -- Normal speed
            end
            
            -- AIMBOT Logic (Simple LookAt)
            if AimbotEnabled and Mouse.Target then
                local target = Mouse.Target
                local part = target
                if target.Parent and target.Parent ~= Character then
                    part = target.Parent
                end
                
                -- Simple aim assist: Move camera towards target slightly
                local diff = (part.Position - RootPart.Position).Unit
                RootPart.CFrame = CFrame.new(RootPart.Position, part.Position)
            end
        end
    end
end)

-- Rainbow Loop for Header Border
spawn(function()
    while true do
        wait(0.05)
        local hue = (tick() * 50) % 360
        Header.BackgroundColor3 = Color3.fromHSV(hue / 360, 1, 1)
    end
end)

print("========================================")
print("xxtt FPS HUB Loaded!")
print("MADE BY @AYE10KUALT")
print("Use Buttons to Toggle Features")
print("Press '-' to Minimize/Maximize")
print("Drag the header to move the UI")
print("========================================")
