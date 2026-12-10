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
local maximoFilas = 5
local contador = 0

local function crearTexto(tamano, color, alineacion, padre)
	local etiqueta = Instance.new("TextLabel")
	etiqueta.Font = Enum.Font.GothamMedium
	etiqueta.TextSize = tamano
	etiqueta.TextScaled = true
	etiqueta.TextColor3 = color
	etiqueta.TextXAlignment = alineacion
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

-- creo la pantalla del ranking por encima de las demas
local pantalla = Instance.new("ScreenGui")
pantalla.Name = "Ranking"
pantalla.ResetOnSpawn = false
pantalla.IgnoreGuiInset = true
pantalla.DisplayOrder = 12
pantalla.Enabled = false
pantalla.Parent = playerGui

-- cuadro del ranking en el centro
local caja = Instance.new("Frame")
caja.AnchorPoint = Vector2.new(0.5, 0.5)
caja.Position = UDim2.new(0.5, 0, 0.5, 0)
caja.Size = UDim2.new(0.82, 0, 0, 390)
caja.BackgroundColor3 = colorPanel
caja.BackgroundTransparency = 0.24
caja.BorderSizePixel = 0

local limiteCaja = Instance.new("UISizeConstraint")
limiteCaja.MinSize = Vector2.new(300, 360)
limiteCaja.MaxSize = Vector2.new(520, 440)
limiteCaja.Parent = caja
caja.Parent = pantalla

-- esquinas redondeadas del cuadro
local esquinas = Instance.new("UICorner")
esquinas.CornerRadius = UDim.new(0, 18)
esquinas.Parent = caja

-- borde de neon del cuadro
local borde = Instance.new("UIStroke")
borde.Color = Color3.fromRGB(255, 255, 255)
borde.Transparency = 0.86
borde.Thickness = 1
borde.Parent = caja

-- titulo del ranking
local titulo = crearTexto(26, colorAcento, Enum.TextXAlignment.Left, caja)
titulo.Text = "Ranking de la ronda"
titulo.Position = UDim2.new(0, 22, 0, 18)
titulo.Size = UDim2.new(1, -44, 0, 34)

-- contenedor donde van las filas
local contenedor = Instance.new("Frame")
contenedor.Position = UDim2.new(0, 20, 0, 66)
contenedor.Size = UDim2.new(1, -40, 1, -84)
contenedor.BackgroundTransparency = 1
contenedor.Parent = caja

-- acomodo las filas una debajo de otra
local lista = Instance.new("UIListLayout")
lista.Padding = UDim.new(0, 8)
lista.SortOrder = Enum.SortOrder.LayoutOrder
lista.Parent = contenedor

-- creo las filas con nombre y puntos
local filas = {}
for numero = 1, maximoFilas do
	local marco = Instance.new("Frame")
	marco.LayoutOrder = numero
	marco.Size = UDim2.new(1, 0, 0, 50)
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

-- lleno las filas con la lista que mando el servidor
local function llenarRanking(ranking)
	for numero = 1, maximoFilas do
		local dato = ranking[numero]
		local fila = filas[numero]
		fila.marco.Visible = dato ~= nil

		if dato then
			fila.posicion.Text = tostring(numero)
			fila.nombre.Text = dato.nombre
			fila.puntos.Text = tostring(dato.total)

			-- mi fila va en verde y los tres primeros con su color
			local color = dato.userId == jugador.UserId and colorAcento or colorTexto
			fila.posicion.TextColor3 = coloresLugar[numero] or colorSecundario
			fila.nombre.TextColor3 = color
			fila.puntos.TextColor3 = color
		end
	end
end

-- cuando llega una pregunta nueva escondo el ranking
Eventos:WaitForChild("NuevaPregunta").OnClientEvent:Connect(function()
	contador += 1
	pantalla.Enabled = false
end)

-- cuando termina la ronda espero unos segundos y muestro el ranking
Eventos:WaitForChild("ResultadoRonda").OnClientEvent:Connect(function(datos)
	contador += 1
	local miContador = contador

	task.spawn(function()
		task.wait(3)

		-- si llego otra pregunta mientras esperaba no muestro nada
		if miContador ~= contador then
			return
		end
		llenarRanking(datos.ranking or {})
		local pantallaPregunta = playerGui:FindFirstChild("Pregunta")
		if pantallaPregunta then
			pantallaPregunta.Enabled = false
		end
		pantalla.Enabled = true
	end)
end)

-- cuando termina la partida escondo el ranking
Eventos:WaitForChild("PodioFinal").OnClientEvent:Connect(function()
	contador += 1
	pantalla.Enabled = false
end)
