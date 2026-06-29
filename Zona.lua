-- [[ FANTOM CLASSIC SCANNER - REBOOT ]] --
local Workspace = game:GetService("Workspace")
local LocalPlayer = game:GetService("Players").LocalPlayer

-- Удаляем старое, чтобы не было конфликтов
if LocalPlayer.PlayerGui:FindFirstChild("FantomClassicScanner") then
    LocalPlayer.PlayerGui.FantomClassicScanner:Destroy()
end

local Screen = Instance.new("ScreenGui")
Screen.Name = "FantomClassicScanner"
Screen.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function CreateMarker(target)
    -- Простая проверка, чтобы не ставить 10 меток на одну вещь
    if target:FindFirstChild("Marker") then return end
    
    local Billboard = Instance.new("BillboardGui")
    Billboard.Name = "Marker"
    Billboard.AlwaysOnTop = true
    Billboard.Size = UDim2.new(0, 100, 0, 50)
    Billboard.Adornee = target
    Billboard.Parent = target
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 1, 0)
    Label.BackgroundTransparency = 1
    Label.Text = target.Name -- Показывает имя объекта
    Label.TextColor3 = Color3.fromRGB(255, 255, 0)
    Label.TextStrokeTransparency = 0
    Label.Parent = Billboard
end

-- Сканируем один раз при запуске
for _, v in pairs(Workspace:GetDescendants()) do
    -- Ищем только те объекты, которые имеют промпт (кнопку взаимодействия)
    if v:IsA("ProximityPrompt") then
        local parent = v.Parent
        if parent and (parent:IsA("Model") or parent:IsA("Part")) then
            CreateMarker(parent)
        end
    end
end

print("Классический сканер Fantom запущен!")
