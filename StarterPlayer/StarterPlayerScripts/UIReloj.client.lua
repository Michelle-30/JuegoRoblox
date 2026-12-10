local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Eventos = ReplicatedStorage:WaitForChild("Eventos")
local jugador = Players.LocalPlayer

local verde = Color3.fromRGB(125, 222, 212)

-- creo la pantalla donde va el reloj
local pantalla = Instance.new("ScreenGui")
pantalla.Name = "Reloj"
pantalla.ResetOnSpawn = false
pantalla.IgnoreGuiInset = true
pantalla.Parent = jugador:WaitForChild("PlayerGui")

-- cuadro del reloj arriba al centro
local marco = Instance.new("Frame")
marco.AnchorPoint = Vector2.new(0.5, 0)
marco.Position = UDim2.new(0.5, 0, 0, 14)
marco.Size = UDim2.new(0, 270, 0, 62)
marco.BackgroundColor3 = Color3.fromRGB(18, 22, 33)
marco.BackgroundTransparency = 0.24
marco.BorderSizePixel = 0
marco.Visible = false
marco.Parent = pantalla

-- esquinas redondeadas del cuadro
local esquinas = Instance.new("UICorner")
esquinas.CornerRadius = UDim.new(0, 14)
esquinas.Parent = marco

-- borde de neon del cuadro
local borde = Instance.new("UIStroke")
borde.Color = Color3.fromRGB(255, 255, 255)
borde.Transparency = 0.86
borde.Thickness = 1
borde.Parent = marco

-- texto de aviso
local aviso = Instance.new("TextLabel")
aviso.Position = UDim2.new(0, 12, 0, 5)
aviso.Size = UDim2.new(1, -24, 0, 20)
aviso.BackgroundTransparency = 1
aviso.Font = Enum.Font.GothamMedium
aviso.TextSize = 13
aviso.TextColor3 = Color3.fromRGB(170, 180, 202)
aviso.Text = "La partida comienza en"
aviso.Parent = marco

-- numeros del reloj
local reloj = Instance.new("TextLabel")
reloj.Size = UDim2.new(1, -24, 0, 30)
reloj.Position = UDim2.new(0, 12, 0, 27)
reloj.BackgroundTransparency = 1
reloj.Font = Enum.Font.GothamMedium
reloj.TextSize = 24
reloj.TextColor3 = verde
reloj.Text = "00:00"
reloj.Parent = marco

-- cuando llega la cuenta regresiva actualizo el reloj
Eventos:WaitForChild("CuentaRegresiva").OnClientEvent:Connect(function(segundos)
	if segundos <= 0 then
		marco.Visible = false
		return
	end

	marco.Visible = true
	reloj.Text = string.format("%02d:%02d", math.floor(segundos / 60), segundos % 60)
end)