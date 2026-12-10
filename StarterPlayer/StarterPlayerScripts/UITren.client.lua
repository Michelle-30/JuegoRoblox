local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local jugador = Players.LocalPlayer
local playerGui = jugador:WaitForChild("PlayerGui")
local Eventos = ReplicatedStorage:WaitForChild("Eventos")
local TrenPregunta = Eventos:WaitForChild("TrenPregunta")
local TrenRespuesta = Eventos:WaitForChild("TrenRespuesta")

-- paleta de colores limpia y semitransparente
local COLOR_PANEL = Color3.fromRGB(18, 22, 33)
local COLOR_BOTON = Color3.fromRGB(36, 42, 58)
local COLOR_HOVER = Color3.fromRGB(48, 56, 78)
local COLOR_CORRECTA = Color3.fromRGB(34, 139, 94)
local COLOR_INCORRECTA = Color3.fromRGB(175, 58, 68)
local COLOR_TEXTO = Color3.fromRGB(244, 246, 252)
local COLOR_SECUNDARIO = Color3.fromRGB(170, 180, 202)
local COLOR_ACENTO = Color3.fromRGB(125, 222, 212)

local letras = { "A", "B", "C", "D" }
local puedeResponder = false
local opcionElegida = nil
local botones = {}

-- creo la interfaz principal
local gui = Instance.new("ScreenGui")
gui.Name = "UITren"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Name = "PanelPregunta"
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.new(0.5, 0, 0.5, 0)
panel.Size = UDim2.new(0.58, 0, 0, 0)
panel.AutomaticSize = Enum.AutomaticSize.Y
panel.BackgroundColor3 = COLOR_PANEL
panel.BackgroundTransparency = 0.24
panel.BorderSizePixel = 0
panel.Visible = false
panel.Parent = gui

local limiteTamano = Instance.new("UISizeConstraint")
limiteTamano.MinSize = Vector2.new(320, 0)
limiteTamano.MaxSize = Vector2.new(700, 480)
limiteTamano.Parent = panel

local esquinaPanel = Instance.new("UICorner")
esquinaPanel.CornerRadius = UDim.new(0, 18)
esquinaPanel.Parent = panel

local bordePanel = Instance.new("UIStroke")
bordePanel.Color = Color3.fromRGB(255, 255, 255)
bordePanel.Transparency = 0.86
bordePanel.Thickness = 1
bordePanel.Parent = panel

local margenPanel = Instance.new("UIPadding")
margenPanel.PaddingLeft = UDim.new(0, 18)
margenPanel.PaddingRight = UDim.new(0, 18)
margenPanel.PaddingTop = UDim.new(0, 12)
margenPanel.PaddingBottom = UDim.new(0, 12)
margenPanel.Parent = panel

local listaVertical = Instance.new("UIListLayout")
listaVertical.SortOrder = Enum.SortOrder.LayoutOrder
listaVertical.Padding = UDim.new(0, 8)
listaVertical.Parent = panel

-- barra superior con estado y boton salir
local barraSuperior = Instance.new("Frame")
barraSuperior.Name = "BarraSuperior"
barraSuperior.LayoutOrder = 1
barraSuperior.Size = UDim2.new(1, 0, 0, 26)
barraSuperior.BackgroundTransparency = 1
barraSuperior.Parent = panel

local etiquetaModo = Instance.new("TextLabel")
etiquetaModo.Size = UDim2.new(0.75, 0, 1, 0)
etiquetaModo.BackgroundTransparency = 1
etiquetaModo.Font = Enum.Font.GothamMedium
etiquetaModo.TextSize = 13
etiquetaModo.TextColor3 = COLOR_ACENTO
etiquetaModo.TextXAlignment = Enum.TextXAlignment.Left
etiquetaModo.Text = "Modo Solitario  •  Velocidad: 22"
etiquetaModo.Parent = barraSuperior

local botonSalir = Instance.new("TextButton")
botonSalir.Name = "BotonSalir"
botonSalir.AnchorPoint = Vector2.new(1, 0.5)
botonSalir.Position = UDim2.new(1, 0, 0.5, 0)
botonSalir.Size = UDim2.new(0, 74, 0, 26)
botonSalir.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
botonSalir.BackgroundTransparency = 0.9
botonSalir.Font = Enum.Font.GothamMedium
botonSalir.TextSize = 12
botonSalir.TextColor3 = COLOR_SECUNDARIO
botonSalir.Text = "Salir"
botonSalir.AutoButtonColor = false
botonSalir.Parent = barraSuperior

local esquinaSalir = Instance.new("UICorner")
esquinaSalir.CornerRadius = UDim.new(0, 8)
esquinaSalir.Parent = botonSalir

botonSalir.MouseEnter:Connect(function()
	botonSalir.BackgroundTransparency = 0.8
	botonSalir.TextColor3 = COLOR_TEXTO
end)

botonSalir.MouseLeave:Connect(function()
	botonSalir.BackgroundTransparency = 0.9
	botonSalir.TextColor3 = COLOR_SECUNDARIO
end)

botonSalir.MouseButton1Click:Connect(function()
	TrenRespuesta:FireServer({ accion = "salir" })
end)

-- texto de la pregunta
local textoPregunta = Instance.new("TextLabel")
textoPregunta.Name = "TextoPregunta"
textoPregunta.LayoutOrder = 2
textoPregunta.Size = UDim2.new(1, 0, 0, 0)
textoPregunta.AutomaticSize = Enum.AutomaticSize.Y
textoPregunta.BackgroundTransparency = 1
textoPregunta.Font = Enum.Font.GothamMedium
textoPregunta.TextSize = 16
textoPregunta.LineHeight = 1.1
textoPregunta.TextColor3 = COLOR_TEXTO
textoPregunta.TextXAlignment = Enum.TextXAlignment.Left
textoPregunta.TextWrapped = true
textoPregunta.Text = ""
textoPregunta.Parent = panel

-- caja opcional para fragmentos de codigo
local cajaCodigo = Instance.new("Frame")
cajaCodigo.Name = "CajaCodigo"
cajaCodigo.LayoutOrder = 3
cajaCodigo.Size = UDim2.new(1, 0, 0, 0)
cajaCodigo.AutomaticSize = Enum.AutomaticSize.Y
cajaCodigo.BackgroundColor3 = Color3.fromRGB(11, 14, 22)
cajaCodigo.BackgroundTransparency = 0.2
cajaCodigo.Visible = false
cajaCodigo.Parent = panel

local esquinaCodigo = Instance.new("UICorner")
esquinaCodigo.CornerRadius = UDim.new(0, 10)
esquinaCodigo.Parent = cajaCodigo

local margenCodigo = Instance.new("UIPadding")
margenCodigo.PaddingLeft = UDim.new(0, 14)
margenCodigo.PaddingRight = UDim.new(0, 14)
margenCodigo.PaddingTop = UDim.new(0, 8)
margenCodigo.PaddingBottom = UDim.new(0, 8)
margenCodigo.Parent = cajaCodigo

local textoCodigo = Instance.new("TextLabel")
textoCodigo.Size = UDim2.new(1, 0, 0, 0)
textoCodigo.AutomaticSize = Enum.AutomaticSize.Y
textoCodigo.BackgroundTransparency = 1
textoCodigo.Font = Enum.Font.Code
textoCodigo.TextSize = 13
textoCodigo.TextColor3 = Color3.fromRGB(205, 225, 255)
textoCodigo.TextXAlignment = Enum.TextXAlignment.Left
textoCodigo.TextWrapped = true
textoCodigo.Text = ""
textoCodigo.Parent = cajaCodigo

-- cuadricula 2x2 de opciones
local contenedorOpciones = Instance.new("Frame")
contenedorOpciones.Name = "Opciones"
contenedorOpciones.LayoutOrder = 4
contenedorOpciones.Size = UDim2.new(1, 0, 0, 96)
contenedorOpciones.BackgroundTransparency = 1
contenedorOpciones.Parent = panel

local grid = Instance.new("UIGridLayout")
grid.CellSize = UDim2.new(0.5, -6, 0, 44)
grid.CellPadding = UDim2.new(0, 12, 0, 8)
grid.SortOrder = Enum.SortOrder.LayoutOrder
grid.Parent = contenedorOpciones

for i = 1, 4 do
	local btn = Instance.new("TextButton")
	btn.Name = "Opcion" .. i
	btn.LayoutOrder = i
	btn.BackgroundColor3 = COLOR_BOTON
	btn.BackgroundTransparency = 0.22
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.Parent = contenedorOpciones

	local esquinaBtn = Instance.new("UICorner")
	esquinaBtn.CornerRadius = UDim.new(0, 12)
	esquinaBtn.Parent = btn

	local bordeBtn = Instance.new("UIStroke")
	bordeBtn.Color = Color3.fromRGB(255, 255, 255)
	bordeBtn.Transparency = 0.9
	bordeBtn.Thickness = 1
	bordeBtn.Parent = btn

	local insignia = Instance.new("TextLabel")
	insignia.Name = "Insignia"
	insignia.AnchorPoint = Vector2.new(0, 0.5)
	insignia.Position = UDim2.new(0, 12, 0.5, 0)
	insignia.Size = UDim2.new(0, 26, 0, 26)
	insignia.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	insignia.BackgroundTransparency = 0.9
	insignia.Font = Enum.Font.GothamBold
	insignia.TextSize = 13
	insignia.TextColor3 = COLOR_TEXTO
	insignia.Text = letras[i]
	insignia.Parent = btn

	local esquinaInsignia = Instance.new("UICorner")
	esquinaInsignia.CornerRadius = UDim.new(0, 7)
	esquinaInsignia.Parent = insignia

	local etiquetaOpcion = Instance.new("TextLabel")
	etiquetaOpcion.Name = "Texto"
	etiquetaOpcion.AnchorPoint = Vector2.new(0, 0.5)
	etiquetaOpcion.Position = UDim2.new(0, 48, 0.5, 0)
	etiquetaOpcion.Size = UDim2.new(1, -54, 0.85, 0)
	etiquetaOpcion.BackgroundTransparency = 1
	etiquetaOpcion.Font = Enum.Font.Gotham
	etiquetaOpcion.TextSize = 13
	etiquetaOpcion.LineHeight = 1.1
	etiquetaOpcion.TextColor3 = COLOR_TEXTO
	etiquetaOpcion.TextXAlignment = Enum.TextXAlignment.Left
	etiquetaOpcion.TextWrapped = true
	etiquetaOpcion.TextScaled = true
	local limiteTamanoTexto = Instance.new("UITextSizeConstraint")
	limiteTamanoTexto.MaxTextSize = 18
	limiteTamanoTexto.MinTextSize = 9
	limiteTamanoTexto.Parent = etiquetaOpcion
	etiquetaOpcion.Text = ""
	etiquetaOpcion.Parent = btn

	btn.MouseEnter:Connect(function()
		if puedeResponder then
			TweenService:Create(btn, TweenInfo.new(0.15), {
				BackgroundColor3 = COLOR_HOVER,
				BackgroundTransparency = 0.08,
			}):Play()
		end
	end)

	btn.MouseLeave:Connect(function()
		if puedeResponder then
			TweenService:Create(btn, TweenInfo.new(0.15), {
				BackgroundColor3 = COLOR_BOTON,
				BackgroundTransparency = 0.22,
			}):Play()
		end
	end)

	btn.MouseButton1Click:Connect(function()
		if not puedeResponder then
			return
		end
		puedeResponder = false
		opcionElegida = i
		btn.BackgroundColor3 = COLOR_HOVER
		btn.BackgroundTransparency = 0.05
		TrenRespuesta:FireServer({ opcion = i })
	end)

	botones[i] = { boton = btn, texto = etiquetaOpcion }
end

-- pie con instruccion o explicacion
local textoPie = Instance.new("TextLabel")
textoPie.Name = "TextoPie"
textoPie.LayoutOrder = 5
textoPie.Size = UDim2.new(1, 0, 0, 0)
textoPie.AutomaticSize = Enum.AutomaticSize.Y
textoPie.BackgroundTransparency = 1
textoPie.Font = Enum.Font.Gotham
textoPie.TextSize = 12
textoPie.TextColor3 = COLOR_SECUNDARIO
textoPie.TextXAlignment = Enum.TextXAlignment.Left
textoPie.TextWrapped = true
textoPie.Text = "Responde para acelerar el carrito"
textoPie.Parent = panel

-- aviso discreto al completar todo el recorrido
local avisoMeta = Instance.new("TextLabel")
avisoMeta.Name = "AvisoMeta"
avisoMeta.AnchorPoint = Vector2.new(0.5, 0)
avisoMeta.Position = UDim2.new(0.5, 0, 0, 28)
avisoMeta.Size = UDim2.new(0, 380, 0, 44)
avisoMeta.BackgroundColor3 = COLOR_PANEL
avisoMeta.BackgroundTransparency = 0.2
avisoMeta.Font = Enum.Font.GothamMedium
avisoMeta.TextSize = 15
avisoMeta.TextColor3 = COLOR_ACENTO
avisoMeta.Text = "Recorrido completado  •  Disfruta la vista"
avisoMeta.Visible = false
avisoMeta.Parent = gui

local esquinaMeta = Instance.new("UICorner")
esquinaMeta.CornerRadius = UDim.new(0, 14)
esquinaMeta.Parent = avisoMeta

-- muestro una pregunta nueva
local function mostrarPregunta(datos)
	opcionElegida = nil
	puedeResponder = true
	etiquetaModo.Text = string.format("Modo Solitario  •  Velocidad: %d", math.round(datos.velocidad or 22))
	textoPregunta.Text = datos.texto or ""
	textoPie.TextColor3 = COLOR_SECUNDARIO
	textoPie.Text = "Elige una respuesta para acelerar el carrito"

	if datos.codigo and datos.codigo ~= "" then
		textoCodigo.Text = datos.codigo
		cajaCodigo.Visible = true
	else
		cajaCodigo.Visible = false
	end

	for i = 1, 4 do
		local item = botones[i]
		local textoOp = datos.opciones and datos.opciones[i]
		if textoOp then
			item.boton.Visible = true
			item.boton.BackgroundColor3 = COLOR_BOTON
			item.boton.BackgroundTransparency = 0.22
			item.texto.Text = textoOp
		else
			item.boton.Visible = false
		end
	end

	panel.Visible = true
end

-- pinto el resultado al responder
local function mostrarResultado(datos)
	puedeResponder = false
	etiquetaModo.Text = string.format("Modo Solitario  •  Velocidad: %d", math.round(datos.velocidad or 22))

	for i = 1, 4 do
		local btn = botones[i].boton
		if i == datos.correcta then
			btn.BackgroundColor3 = COLOR_CORRECTA
			btn.BackgroundTransparency = 0.12
		elseif i == opcionElegida then
			btn.BackgroundColor3 = COLOR_INCORRECTA
			btn.BackgroundTransparency = 0.12
		else
			btn.BackgroundTransparency = 0.48
		end
	end

	if datos.explicacion and datos.explicacion ~= "" then
		textoPie.TextColor3 = COLOR_TEXTO
		textoPie.Text = datos.explicacion
	end
end

TrenPregunta.OnClientEvent:Connect(function(datos)
	if type(datos) ~= "table" then
		return
	end

	if datos.accion == "pregunta" then
		mostrarPregunta(datos)
	elseif datos.accion == "resultado" then
		mostrarResultado(datos)
	elseif datos.accion == "cerrar" then
		puedeResponder = false
		panel.Visible = false
		if datos.felicidades then
			avisoMeta.Visible = true
			task.delay(4, function()
				avisoMeta.Visible = false
			end)
		end
	end
end)