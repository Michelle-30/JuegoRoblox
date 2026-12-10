local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Eventos = ReplicatedStorage:WaitForChild("Eventos")
local jugador = Players.LocalPlayer

local colorFondo = Color3.fromRGB(18, 22, 33)
local colorCaja = Color3.fromRGB(36, 42, 58)
local colorTexto = Color3.fromRGB(244, 246, 252)
local colorGris = Color3.fromRGB(170, 180, 202)
local colorVerde = Color3.fromRGB(125, 222, 212)
local colorRojo = Color3.fromRGB(175, 58, 68)
local colorCorrecto = Color3.fromRGB(34, 139, 94)
local colorIncorrecto = Color3.fromRGB(175, 58, 68)
local colorHover = Color3.fromRGB(48, 56, 78)
local coloresOpcion = {
	Color3.fromRGB(255, 255, 255),
	Color3.fromRGB(255, 255, 255),
	Color3.fromRGB(255, 255, 255),
	Color3.fromRGB(255, 255, 255),
}
local letras = { "A", "B", "C", "D" }

-- variables para controlar la ronda
local rondaActual = 0
local miRespuesta = nil
local puedeResponder = false
local tweenBarra = nil

-- funcion para crear textos que se ajustan a su cuadro
local function crearTexto(nombre, tamano, color, padre)
	local etiqueta = Instance.new("TextLabel")
	etiqueta.Name = nombre
	etiqueta.Font = Enum.Font.GothamMedium
	etiqueta.TextSize = tamano
	etiqueta.TextScaled = true
	etiqueta.TextColor3 = color
	etiqueta.BackgroundTransparency = 1
	etiqueta.TextWrapped = true
	etiqueta.TextXAlignment = Enum.TextXAlignment.Left
	etiqueta.TextYAlignment = Enum.TextYAlignment.Top
	etiqueta.Parent = padre

	-- limito el tamano para que el texto se ajuste a su cuadro
	local limite = Instance.new("UITextSizeConstraint")
	limite.MaxTextSize = tamano
	limite.MinTextSize = 10
	limite.Parent = etiqueta
	return etiqueta
end

-- funcion para redondear las esquinas y poner borde
local function darEstilo(objeto, colorBorde, grosor)
	local esquinas = Instance.new("UICorner")
	esquinas.CornerRadius = UDim.new(0, 10)
	esquinas.Parent = objeto

	local borde = Instance.new("UIStroke")
	borde.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	borde.Color = Color3.fromRGB(255, 255, 255)
	borde.Transparency = 0.9
	borde.Thickness = 1
	borde.Parent = objeto
	return borde
end

-- creo la pantalla completa
local pantalla = Instance.new("ScreenGui")
pantalla.Name = "Pregunta"
pantalla.ResetOnSpawn = false
pantalla.IgnoreGuiInset = true
pantalla.DisplayOrder = 10
pantalla.Enabled = false
pantalla.Parent = jugador:WaitForChild("PlayerGui")

local fondo = Instance.new("Frame")
fondo.Name = "PanelPregunta"
fondo.AnchorPoint = Vector2.new(0.5, 0.5)
fondo.Position = UDim2.new(0.5, 0, 0.5, 0)
fondo.Size = UDim2.new(0.82, 0, 0.8, 0)
fondo.BackgroundColor3 = colorFondo
fondo.BackgroundTransparency = 0.24
fondo.BorderSizePixel = 0
fondo.Parent = pantalla
darEstilo(fondo, Color3.fromRGB(255, 255, 255), 1)
fondo:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 18)

local limitePanel = Instance.new("UISizeConstraint")
limitePanel.MinSize = Vector2.new(320, 300)
limitePanel.MaxSize = Vector2.new(1240, 820)
limitePanel.Parent = fondo

local margenPanel = Instance.new("UIPadding")
margenPanel.PaddingLeft = UDim.new(0, 22)
margenPanel.PaddingRight = UDim.new(0, 22)
margenPanel.PaddingTop = UDim.new(0, 18)
margenPanel.PaddingBottom = UDim.new(0, 18)
margenPanel.Parent = fondo

-- texto de arriba con el numero de pregunta y la dificultad
local encabezado = crearTexto("Encabezado", 24, colorVerde, fondo)
encabezado.Position = UDim2.new(0.05, 0, 0.03, 0)
encabezado.Size = UDim2.new(0.6, 0, 0.06, 0)

-- texto con los segundos que quedan
local segundosTexto = crearTexto("Segundos", 28, colorTexto, fondo)
segundosTexto.Position = UDim2.new(0.75, 0, 0.03, 0)
segundosTexto.Size = UDim2.new(0.2, 0, 0.06, 0)
segundosTexto.TextXAlignment = Enum.TextXAlignment.Right

-- barra de tiempo
local pista = Instance.new("Frame")
pista.Position = UDim2.new(0.05, 0, 0.1, 0)
pista.Size = UDim2.new(0.9, 0, 0.012, 0)
pista.BackgroundColor3 = colorCaja
pista.BorderSizePixel = 0
pista.Parent = fondo

local barra = Instance.new("Frame")
barra.Size = UDim2.new(1, 0, 1, 0)
barra.BackgroundColor3 = colorVerde
barra.BorderSizePixel = 0
barra.Parent = pista

-- texto de la pregunta
local textoPregunta = crearTexto("Pregunta", 32, colorTexto, fondo)
textoPregunta.Position = UDim2.new(0.05, 0, 0.14, 0)
textoPregunta.Size = UDim2.new(0.9, 0, 0.14, 0)

-- caja para el codigo
local cajaCodigo = Instance.new("Frame")
cajaCodigo.Position = UDim2.new(0.05, 0, 0.29, 0)
cajaCodigo.Size = UDim2.new(0.9, 0, 0.24, 0)
cajaCodigo.BackgroundColor3 = Color3.fromRGB(11, 14, 22)
cajaCodigo.BackgroundTransparency = 0.2
cajaCodigo.BorderSizePixel = 0
cajaCodigo.Parent = fondo
darEstilo(cajaCodigo, colorGris, 1)

local textoCodigo = crearTexto("Codigo", 22, colorVerde, cajaCodigo)
textoCodigo.Position = UDim2.new(0.02, 0, 0.05, 0)
textoCodigo.Size = UDim2.new(0.96, 0, 0.9, 0)

-- cuadro donde van las cuatro opciones en forma de rejilla
local cuadroOpciones = Instance.new("Frame")
cuadroOpciones.BackgroundTransparency = 1
cuadroOpciones.Parent = fondo

local rejilla = Instance.new("UIGridLayout")
rejilla.CellSize = UDim2.new(0.49, 0, 0.48, 0)
rejilla.CellPadding = UDim2.new(0.02, 0, 0.04, 0)
rejilla.SortOrder = Enum.SortOrder.LayoutOrder
rejilla.Parent = cuadroOpciones

-- texto de abajo para avisos y explicacion
local mensaje = crearTexto("Mensaje", 22, colorGris, fondo)
mensaje.Position = UDim2.new(0.05, 0, 0.89, 0)
mensaje.Size = UDim2.new(0.9, 0, 0.1, 0)

-- creo los cuatro botones de respuesta
local botones = {}
local bordes = {}
for numero = 1, 4 do
	local boton = Instance.new("TextButton")
	boton.Name = "Opcion" .. numero
	boton.LayoutOrder = numero
	boton.Font = Enum.Font.GothamMedium
	boton.TextSize = 18
	boton.TextColor3 = colorTexto
	boton.TextWrapped = true
	boton.TextScaled = true
	boton.TextXAlignment = Enum.TextXAlignment.Left
	boton.TextYAlignment = Enum.TextYAlignment.Center
	boton.AutoButtonColor = false
	boton.BackgroundColor3 = colorCaja
	boton.BackgroundTransparency = 0.22
	boton.BorderSizePixel = 0
	boton.Parent = cuadroOpciones

	local margenBoton = Instance.new("UIPadding")
	margenBoton.PaddingLeft = UDim.new(0, 16)
	margenBoton.PaddingRight = UDim.new(0, 12)
	margenBoton.Parent = boton

	-- limito el tamano del texto del boton
	local limiteBoton = Instance.new("UITextSizeConstraint")
	limiteBoton.MaxTextSize = 18
	limiteBoton.MinTextSize = 10
	limiteBoton.Parent = boton

	bordes[numero] = darEstilo(boton, coloresOpcion[numero], 1)
	botones[numero] = boton

	boton.MouseEnter:Connect(function()
		if puedeResponder then
			TweenService:Create(boton, TweenInfo.new(0.15), {
				BackgroundColor3 = colorHover,
				BackgroundTransparency = 0.08,
			}):Play()
		end
	end)

	boton.MouseLeave:Connect(function()
		if puedeResponder then
			TweenService:Create(boton, TweenInfo.new(0.15), {
				BackgroundColor3 = colorCaja,
				BackgroundTransparency = 0.22,
			}):Play()
		end
	end)

	-- cuando le doy clic mando mi respuesta al servidor
	boton.MouseButton1Click:Connect(function()
		if not puedeResponder or miRespuesta ~= nil then
			return
		end
		miRespuesta = numero
		Eventos.EnviarRespuesta:FireServer(numero)

		-- marco la opcion que elegi
		bordes[numero].Thickness = 2
		mensaje.Text = "respuesta enviada, esperando a los demás"
		mensaje.TextColor3 = colorVerde
	end)
end

-- muestro una pregunta nueva
local function mostrarPregunta(datos)
	rondaActual += 1
	local rondaLocal = rondaActual
	miRespuesta = nil
	puedeResponder = true

	encabezado.Text = "Pregunta " .. datos.numero .. "  [" .. datos.dificultad .. "]"
	textoPregunta.Text = datos.texto
	mensaje.Text = "elige una opción"
	mensaje.TextColor3 = colorGris

	-- muestro u oculto el codigo y acomodo las opciones
	if datos.codigo then
		cajaCodigo.Visible = true
		textoCodigo.Text = datos.codigo
		cuadroOpciones.Position = UDim2.new(0.05, 0, 0.55, 0)
		cuadroOpciones.Size = UDim2.new(0.9, 0, 0.32, 0)
	else
		cajaCodigo.Visible = false
		cuadroOpciones.Position = UDim2.new(0.05, 0, 0.32, 0)
		cuadroOpciones.Size = UDim2.new(0.9, 0, 0.5, 0)
	end

	-- pongo el texto de cada opcion
	for numero = 1, 4 do
		local texto = datos.opciones[numero]
		botones[numero].Visible = texto ~= nil
		if texto then
			botones[numero].Text = letras[numero] .. "  " .. texto
		end
		botones[numero].BackgroundColor3 = colorCaja
		botones[numero].BackgroundTransparency = 0.22
		bordes[numero].Thickness = 2
	end

	-- reinicio la barra y la dejo bajar hasta cero
	barra.Size = UDim2.new(1, 0, 1, 0)
	barra.BackgroundColor3 = colorVerde
	tweenBarra = TweenService:Create(barra, TweenInfo.new(datos.tiempo, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 1, 0) })
	tweenBarra:Play()

	pantalla.Enabled = true

	-- actualizo los segundos que quedan
	local inicio = os.clock()
	task.spawn(function()
		while rondaLocal == rondaActual and puedeResponder do
			local restante = math.max(0, math.ceil(datos.tiempo - (os.clock() - inicio)))
			segundosTexto.Text = string.format("%02d", restante)

			-- cuando quedan pocos segundos todo se pone rojo
			if restante <= 5 then
				barra.BackgroundColor3 = colorRojo
				segundosTexto.TextColor3 = colorRojo
			else
				segundosTexto.TextColor3 = colorTexto
			end
			task.wait(0.1)
		end
	end)
end

-- muestro el resultado de la ronda
local function mostrarResultado(datos)
	puedeResponder = false
	if tweenBarra then
		tweenBarra:Cancel()
	end

	-- pinto la correcta de verde y mi respuesta de rojo si fallé
	botones[datos.correcta].BackgroundColor3 = colorCorrecto
	if miRespuesta ~= nil and miRespuesta ~= datos.correcta then
		botones[miRespuesta].BackgroundColor3 = colorIncorrecto
	end

	local veredicto
	if miRespuesta == nil then
		veredicto = "No respondiste"
		mensaje.TextColor3 = colorGris
	elseif miRespuesta == datos.correcta then
		veredicto = "Correcto"
		mensaje.TextColor3 = colorVerde
	else
		veredicto = "Incorrecto"
		mensaje.TextColor3 = colorRojo
	end
	mensaje.Text = veredicto .. "\n" .. datos.explicacion
end

Eventos:WaitForChild("NuevaPregunta").OnClientEvent:Connect(mostrarPregunta)
Eventos:WaitForChild("ResultadoRonda").OnClientEvent:Connect(mostrarResultado)

-- cuando termina la partida escondo la pantalla
Eventos:WaitForChild("PodioFinal").OnClientEvent:Connect(function()
	puedeResponder = false
	pantalla.Enabled = false
end)