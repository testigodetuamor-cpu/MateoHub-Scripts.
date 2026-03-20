-- [[ MATEOHUB V2 - PREPARADO PARA DELTA / LOADSTRING ]] --

-- 1. Limpieza: Si ya existe una versión abierta, la cierra antes de cargar
if game.CoreGui:FindFirstChild("MateoHub") then 
    game.CoreGui.MateoHub:Destroy() 
end

local player = game.Players.LocalPlayer
local pGui = player:WaitForChild("PlayerGui")
local coreGui = game:GetService("CoreGui") -- Mejor para inyectores

-- 2. Crear Interfaz MateoHub
local MateoHub = Instance.new("ScreenGui")
MateoHub.Name = "MateoHub"
MateoHub.Parent = coreGui -- Se oculta mejor de los sistemas básicos

local MainButton = Instance.new("TextButton")
local Corner = Instance.new("UICorner")
local Stroke = Instance.new("UIStroke")

-- Estilo de la Bolita
MainButton.Name = "MainButton"
MainButton.Parent = MateoHub
MainButton.Size = UDim2.new(0, 70, 0, 70)
MainButton.Position = UDim2.new(0.1, 0, 0.5, 0)
MainButton.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainButton.Text = "MATEO\nHUB"
MainButton.TextColor3 = Color3.fromRGB(0, 255, 150) -- Verde Neón
MainButton.Font = Enum.Font.GothamBold
MainButton.TextSize = 12
MainButton.Active = true
MainButton.Draggable = true -- Para moverla en Delta

Corner.CornerRadius = UDim.new(1, 0)
Corner.Parent = MainButton

Stroke.Color = Color3.fromRGB(0, 255, 150)
Stroke.Thickness = 3
Stroke.Parent = MainButton

-- 3. LÓGICA: GIVE ALL & AUTO ACCEPT
MainButton.MouseButton1Click:Connect(function()
    local backpack = player:FindFirstChild("Backpack")
    
    -- Detectar ventana de Trade (Nombres comunes)
    local tradeUI = pGui:FindFirstChild("TradeGui") or pGui:FindFirstChild("TradingFrame") or pGui:FindFirstChild("Trade")

    if not tradeUI or not tradeUI.Visible then
        print("MateoHub: Abre el trade primero.")
        MainButton.TextColor3 = Color3.fromRGB(255, 0, 0) -- Cambia a Rojo si falla
        task.wait(1)
        MainButton.TextColor3 = Color3.fromRGB(0, 255, 150)
        return
    end

    -- Pasar armas de un tirón
    local items = backpack:GetChildren()
    for _, item in pairs(items) do
        if item:IsA("Tool") then
            -- Ruta genérica de oferta, cámbiala si el juego es específico
            item.Parent = tradeUI:FindFirstChild("OfferFrame") or tradeUI:FindFirstChild("Inventory") or tradeUI
        end
    end
    print("MateoHub: Armas pasadas.")

    task.wait(0.3) -- Pausa para que el servidor procese

    -- Auto Aceptar (Busca botones comunes)
    local botones = {"Accept", "Confirm", "Ready", "Aceptar", "Confirmar"}
    for _, nombre in pairs(botones) do
        local btn = tradeUI:FindFirstChild(nombre, true)
        if btn and btn:IsA("TextButton") then
            -- Simular click en el botón de aceptar
            local posOriginal = btn.Position
            btn.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
            -- En muchos juegos esto dispara el evento de aceptar
            if getconnections then
                for _, connection in pairs(getconnections(btn.MouseButton1Click)) do
                    connection:Fire()
                end
            end
            break
        end
    end
    print("MateoHub: Trade Aceptado.")
end)
