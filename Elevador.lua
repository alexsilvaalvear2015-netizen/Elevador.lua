-- ELEVADOR NORMAL (sin loadstring)

if game.CoreGui:FindFirstChild("ElevadorGUI") then
    game.CoreGui.ElevadorGUI:Destroy()
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ElevadorGUI"
gui.Parent = game.CoreGui

-- 🔼 BOTÓN SUBIR
local subir = Instance.new("TextButton")
subir.Size = UDim2.new(0, 150, 0, 55)
subir.Position = UDim2.new(0.5, -160, 0.8, 0)
subir.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
subir.TextColor3 = Color3.fromRGB(255, 255, 255)
subir.Text = "⬆ Elevador"
subir.TextScaled = true
subir.BorderSizePixel = 0
subir.Active = true
subir.Draggable = true
subir.Parent = gui

-- 🔽 BOTÓN BAJAR
local bajar = Instance.new("TextButton")
bajar.Size = UDim2.new(0, 150, 0, 55)
bajar.Position = UDim2.new(0.5, 10, 0.8, 0)
bajar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
bajar.TextColor3 = Color3.fromRGB(255, 255, 255)
bajar.Text = "⬇ Bajar"
bajar.TextScaled = true
bajar.BorderSizePixel = 0
bajar.Active = true
bajar.Draggable = true
bajar.Parent = gui

-- FUNCIONES
subir.MouseButton1Click:Connect(function()
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Velocity = Vector3.new(0, 100, 0)
    end
end)

bajar.MouseButton1Click:Connect(function()
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.Velocity = Vector3.new(0, -100, 0)
    end
end)
