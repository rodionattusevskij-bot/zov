local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Состояние функций
local noclip = false
local hiddenfling = false

-- Создание Интерфейса (Мод Меню)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local MenuTitle = Instance.new("TextLabel")
local UIListLayout = Instance.new("UIListLayout")

-- Кнопка Ноуклипа
local NoclipButton = Instance.new("TextButton")
-- Кнопка Флинга
local FlingButton = Instance.new("TextButton")

-- Настройки GUI (Защита от сброса при смерти)
ScreenGui.Name = "DeltaModMenu"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

-- Главная Рамка Меню
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.BorderSizePixel = 2
MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 160, 0, 150)
MainFrame.Active = true

-- Заголовок Меню
MenuTitle.Name = "MenuTitle"
MenuTitle.Parent = MainFrame
MenuTitle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MenuTitle.BorderColor3 = Color3.fromRGB(255, 255, 255)
MenuTitle.BorderSizePixel = 1
MenuTitle.Size = UDim2.new(1, 0, 0, 30)
MenuTitle.Font = Enum.Font.SourceSansBold
MenuTitle.Text = "DELTA MOD MENU"
MenuTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
MenuTitle.TextSize = 18

-- Список для автоматического выравнивания кнопок
UIListLayout.Parent = MainFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- Прослойка-отступ под заголовком
local PaddingOffset = Instance.new("Frame")
PaddingOffset.Size = UDim2.new(1, 0, 0, 25)
PaddingOffset.BackgroundTransparency = 1
PaddingOffset.Parent = MainFrame
PaddingOffset.LayoutOrder = 1

-- Настройка кнопки Noclip
NoclipButton.Name = "NoclipButton"
NoclipButton.Parent = MainFrame
NoclipButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
NoclipButton.BorderColor3 = Color3.fromRGB(255, 38, 38)
NoclipButton.BorderSizePixel = 2
NoclipButton.Size = UDim2.new(0, 135, 0, 35)
NoclipButton.Font = Enum.Font.SourceSans
NoclipButton.Text = "Noclip: OFF"
NoclipButton.TextColor3 = Color3.fromRGB(255, 255, 255)
NoclipButton.TextSize = 22
NoclipButton.LayoutOrder = 2

-- Настройка кнопки Fling
FlingButton.Name = "FlingButton"
FlingButton.Parent = MainFrame
FlingButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FlingButton.BorderColor3 = Color3.fromRGB(255, 38, 38)
FlingButton.BorderSizePixel = 2
FlingButton.Size = UDim2.new(0, 135, 0, 35)
FlingButton.Font = Enum.Font.SourceSans
FlingButton.Text = "Fling: OFF"
FlingButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FlingButton.TextSize = 22
FlingButton.LayoutOrder = 3

--- ==========================================
--- ЛОГИКА ФУНКЦИЙ (СКРИПТЫ)
--- ==========================================

-- Плавное мобильное перетаскивание всего Меню
local dragging, dragInput, dragStart, startPos
local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- 1. Логика Кнопки Ноуклипа
NoclipButton.MouseButton1Click:Connect(function()
    noclip = not noclip
    if noclip then
        NoclipButton.Text = "Noclip: ON"
        NoclipButton.BorderColor3 = Color3.fromRGB(38, 255, 38)
    else
        NoclipButton.Text = "Noclip: OFF"
        NoclipButton.BorderColor3 = Color3.fromRGB(255, 38, 38)
    end
end)

RunService.Stepped:Connect(function()
    if noclip and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- 2. Логика Твоего Флинга (Touch Fling)
if not ReplicatedStorage:FindFirstChild("juisdfj0i32i0eidsuf0iok") then
    local detection = Instance.new("Decal")
    detection.Name = "juisdfj0i32i0eidsuf0iok"
    detection.Parent = ReplicatedStorage
end

local function fling()
    local hrp, c, vel, movel = nil, nil, nil, 0.1
    while true do
        RunService.Heartbeat:Wait()
        if hiddenfling then
            while hiddenfling and not (c and c.Parent and hrp and hrp.Parent) do
                RunService.Heartbeat:Wait()
                c = LocalPlayer.Character
                hrp = c and c:FindFirstChild("HumanoidRootPart")
            end

            if hiddenfling then
                vel = hrp.Velocity
                hrp.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
                RunService.RenderStepped:Wait()
                if c and c.Parent and hrp and hrp.Parent then
                    hrp.Velocity = vel
                end
                RunService.Stepped:Wait()
                if c and c.Parent and hrp and hrp.Parent then
                    hrp.Velocity = vel + Vector3.new(0, movel, 0)
                    movel = movel * -1
                end
            end
        end
    end
end

FlingButton.MouseButton1Click:Connect(function()
    hiddenfling = not hiddenfling
    if hiddenfling then
        FlingButton.Text = "Fling: ON"
        FlingButton.BorderColor3 = Color3.fromRGB(38, 255, 38)
    else
        FlingButton.Text = "Fling: OFF"
        FlingButton.BorderColor3 = Color3.fromRGB(255, 38, 38)
    end
end)

-- Запуск цикла флинга в отдельном потоке (coroutine)
coroutine.wrap(fling)()
