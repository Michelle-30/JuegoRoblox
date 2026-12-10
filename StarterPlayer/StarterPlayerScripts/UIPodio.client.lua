local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Eventos = ReplicatedStorage:WaitForChild("Eventos")
local jugador = Players.LocalPlayer
local playerGui = jugador:WaitForChild("PlayerGui")

local colorPanel = Color3.fromRGB(18, 22, 33)
local colorFila = Color3.fromRGB(36, 42, 58)
local colorTexto = Color3.fromRGB(244, 246, 252)
local colorSecundario = Color3.fromRGB(170, 180, 202)
local colorAcento = Color3.fromRGB(125, 222, 212)
local coloresLugar = {
	Color3.fromRGB(232, 205, 132),
	Color3.fromRGB(200, 210, 225),
	Color3.fromRGB(207, 159, 125),
}

local function crearTexto(tamano, color, alineacion, padre)
	local etiqueta = Instance.new("TextLabel")
	etiqueta.Font = Enum.Font.GothamMedium
	etiqueta.TextSize = tamano
	etiqueta.TextScaled = true
	etiqueta.TextColor3 = color
	etiqueta.TextXAlignment = alineacion or Enum.TextXAlignment.Left
	etiqueta.TextYAlignment = Enum.TextYAlignment.Center
	etiqueta.TextWrapped = true
	etiqueta.BackgroundTransparency = 1
	etiqueta.Parent = padre

	local limite = Instance.new("UITextSizeConstraint")
	limite.MaxTextSize = tamano
	limite.MinTextSize = 10
	limite.Parent = etiqueta
	return etiqueta
end

-- creo la pantalla del podio por encima de las demas
local pantalla = Instance.new("ScreenGui")
pantalla.Name = "Podio"
pantalla.ResetOnSpawn = false
pantalla.IgnoreGuiInset = true
pantalla.DisplayOrder = 13
pantalla.Enabled = false
pantalla.Parent = playerGui

local fondo = Instance.new("Frame")
fondo.Name = "TarjetaPodio"
fondo.AnchorPoint = Vector2.new(0.5, 0.5)
fondo.Position = UDim2.new(0.5, 0, 0.5, 0)
fondo.Size = UDim2.new(0.82, 0, 0, 350)
fondo.BackgroundColor3 = colorPanel
fondo.BackgroundTransparency = 0.24
fondo.BorderSizePixel = 0
fondo.Parent = pantalla

local limiteFondo = Instance.new("UISizeConstraint")
limiteFondo.MinSize = Vector2.new(300, 330)
limiteFondo.MaxSize = Vector2.new(520, 390)
limiteFondo.Parent = fondo

local esquinasFondo = Instance.new("UICorner")
esquinasFondo.CornerRadius = UDim.new(0, 18)
esquinasFondo.Parent = fondo

local bordeFondo = Instance.new("UIStroke")
bordeFondo.Color = Color3.fromRGB(255, 255, 255)
bordeFondo.Transparency = 0.86
bordeFondo.Thickness = 1
bordeFondo.Parent = fondo

-- titulo de arriba
local titulo = crearTexto(26, colorAcento, Enum.TextXAlignment.Left, fondo)
titulo.Text = "Podio final"
titulo.Position = UDim2.new(0, 22, 0, 18)
titulo.Size = UDim2.new(1, -44, 0, 34)

-- texto con mi lugar y mis puntos
local resultado = crearTexto(17, colorAcento, Enum.TextXAlignment.Left, fondo)
resultado.Position = UDim2.new(0, 22, 0, 250)
resultado.Size = UDim2.new(1, -44, 0, 28)

-- texto de abajo que avisa de la siguiente partida
local aviso = crearTexto(14, colorSecundario, Enum.TextXAlignment.Left, fondo)
aviso.Text = "La siguiente partida empieza pronto"
aviso.Position = UDim2.new(0, 22, 0, 292)
aviso.Size = UDim2.new(1, -44, 0, 24)

local contenedor = Instance.new("Frame")
contenedor.Position = UDim2.new(0, 20, 0, 64)
contenedor.Size = UDim2.new(1, -40, 0, 174)
contenedor.BackgroundTransparency = 1
contenedor.Parent = fondo

local lista = Instance.new("UIListLayout")
lista.Padding = UDim.new(0, 8)
lista.SortOrder = Enum.SortOrder.LayoutOrder
lista.Parent = contenedor

local filas = {}
for numero = 1, 3 do
	local marco = Instance.new("Frame")
	marco.LayoutOrder = numero
	marco.Size = UDim2.new(1, 0, 0, 52)
	marco.BackgroundColor3 = colorFila
	marco.BackgroundTransparency = 0.22
	marco.BorderSizePixel = 0
	marco.Visible = false
	marco.Parent = contenedor

	local esquinasFila = Instance.new("UICorner")
	esquinasFila.CornerRadius = UDim.new(0, 12)
	esquinasFila.Parent = marco

	local bordeFila = Instance.new("UIStroke")
	bordeFila.Color = Color3.fromRGB(255, 255, 255)
	bordeFila.Transparency = 0.9
	bordeFila.Thickness = 1
	bordeFila.Parent = marco

	local posicion = crearTexto(18, colorSecundario, Enum.TextXAlignment.Center, marco)
	posicion.Position = UDim2.new(0, 10, 0, 0)
	posicion.Size = UDim2.new(0, 42, 1, 0)

	local nombre = crearTexto(20, colorTexto, Enum.TextXAlignment.Left, marco)
	nombre.Position = UDim2.new(0, 58, 0, 0)
	nombre.Size = UDim2.new(1, -180, 1, 0)

	local puntos = crearTexto(18, colorTexto, Enum.TextXAlignment.Right, marco)
	puntos.AnchorPoint = Vector2.new(1, 0)
	puntos.Position = UDim2.new(1, -16, 0, 0)
	puntos.Size = UDim2.new(0, 100, 1, 0)

	filas[numero] = { marco = marco, posicion = posicion, nombre = nombre, puntos = puntos }
end

-- lleno el podio con el ranking que mando el servidor
local function mostrarPodio(ranking)
	for numero = 1, 3 do
		local dato = ranking[numero]
		local fila = filas[numero]
		fila.marco.Visible = dato ~= nil

		if dato then
			fila.posicion.Text = tostring(numero)
			fila.posicion.TextColor3 = coloresLugar[numero]
			fila.nombre.Text = dato.nombre
			fila.puntos.Text = tostring(dato.total)
		end
	end

	resultado.Text = ""
	for numero, dato in ipairs(ranking) do
		if dato.userId == jugador.UserId then
			resultado.Text = string.format("Tu puesto: %d de %d  ·  %d puntos", numero, #ranking, dato.total)
			break
		end
	end

	local pantallaPregunta = playerGui:FindFirstChild("Pregunta")
	if pantallaPregunta then
		pantallaPregunta.Enabled = false
	end
	pantalla.Enabled = true
end

-- cuando termina la partida muestro el podio
Eventos:WaitForChild("PodioFinal").OnClientEvent:Connect(function(datos)
	mostrarPodio(datos.ranking or {})
end)

-- cuando empieza el reloj de la siguiente partida lo escondo
Eventos:WaitForChild("CuentaRegresiva").OnClientEvent:Connect(function(segundos)
	if segundos > 0 then
		pantalla.Enabled = false
	end
end)

-- si llega una pregunta tambien lo escondo
Eventos:WaitForChild("NuevaPregunta").OnClientEvent:Connect(function()
	pantalla.Enabled = false
end)
