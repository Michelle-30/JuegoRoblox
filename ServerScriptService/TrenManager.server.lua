local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local RunService = game:GetService("RunService")

local Banco = require(ServerScriptService:WaitForChild("BancoRespaldo"))
local Eventos = ReplicatedStorage:WaitForChild("Eventos")
local TrenPregunta = Eventos:WaitForChild("TrenPregunta")
local TrenRespuesta = Eventos:WaitForChild("TrenRespuesta")

local carpetaTren = workspace:WaitForChild("TrenSolitario")
local botonCarrito = carpetaTren:WaitForChild("BotonCarrito")
local carritoBase = carpetaTren:WaitForChild("CarritoBase")
local carpetaRiel = carpetaTren:WaitForChild("Riel")
local meta = carpetaTren:WaitForChild("Meta")
local carpetaArcos = carpetaTren:FindFirstChild("ArcosPregunta")

-- configuracion de velocidades y preguntas por arco
local VELOCIDAD_INICIAL = 22
local VELOCIDAD_MINIMA = 12
local VELOCIDAD_MAXIMA = 65
local SUBIDA_ACIERTO = 6
local BAJADA_FALLO = 4
local PREGUNTAS_POR_ARCO = 2

-- guardo los jugadores que van subidos en un carrito
local activos = {}

-- obtengo la posicion de una pieza o modelo
local function obtenerCFrame(objeto)
	if objeto:IsA("BasePart") then
		return objeto.CFrame
	end
	return objeto:GetPivot()
end

-- ordeno unicamente los puntos llamados Punto1, Punto2, ...
local function obtenerPuntosRiel()
	local puntos = {}
	for _, objeto in ipairs(carpetaRiel:GetChildren()) do
		if objeto:IsA("BasePart") then
			local numero = tonumber(string.match(objeto.Name, "^Punto(%d+)$"))
			if numero then
				table.insert(puntos, { numero = numero, parte = objeto })
			end
		end
	end

	table.sort(puntos, function(a, b)
		return a.numero < b.numero
	end)

	local ordenados = {}
	for _, item in ipairs(puntos) do
		table.insert(ordenados, item.parte)
	end
	return ordenados
end

local puntosRiel = obtenerPuntosRiel()

-- guardo los arcos de pregunta si existen en el mapa
local listaArcos = {}
if carpetaArcos then
	for _, arco in ipairs(carpetaArcos:GetChildren()) do
		if arco:IsA("BasePart") or arco:IsA("Model") then
			table.insert(listaArcos, {
				objeto = arco,
				posicion = obtenerCFrame(arco).Position,
			})
		end
	end
end

-- calculo puntos de respaldo por si no se detecta carpeta de arcos
local function obtenerCheckpoints(totalPuntos)
	local marcas = {}
	local fracciones = { 0.11, 0.28, 0.44, 0.61, 0.78, 0.92 }
	for _, fraccion in ipairs(fracciones) do
		local indice = math.clamp(math.round(totalPuntos * fraccion), 2, totalPuntos - 1)
		marcas[indice] = true
	end
	return marcas
end

local checkpoints = obtenerCheckpoints(#puntosRiel)

-- elijo dificultad segun el avance del carrito en el riel
local function dificultadPorAvance(indice, total)
	local progreso = indice / math.max(1, total)
	if progreso <= 0.35 then
		return "facil"
	end
	if progreso <= 0.75 then
		return "medio"
	end
	return "dificil"
end

-- busco una pregunta del banco intentando no repetir las recientes
local function siguientePregunta(estado)
	local dificultad = dificultadPorAvance(estado.indicePunto, #puntosRiel)
	local pregunta = nil

	for _ = 1, 8 do
		local candidata = Banco.ObtenerPregunta(dificultad) or Banco.ObtenerPregunta("facil")
		if candidata and not estado.vistas[candidata.texto] then
			pregunta = candidata
			break
		end
		pregunta = candidata
	end

	if pregunta then
		estado.vistas[pregunta.texto] = true
	end
	return pregunta
end

-- mando una pregunta nueva al jugador del carrito
local function enviarPregunta(jugador)
	local estado = activos[jugador.UserId]
	if estado == nil then
		return
	end

	local pregunta = siguientePregunta(estado)
	if pregunta == nil then
		warn("no se encontraron preguntas en BancoRespaldo")
		return
	end

	estado.preguntaId += 1
	estado.pregunta = pregunta
	estado.esperando = true

	TrenPregunta:FireClient(jugador, {
		accion = "pregunta",
		texto = pregunta.texto,
		codigo = pregunta.codigo,
		opciones = pregunta.opciones,
		dificultad = pregunta.dificultad,
		velocidad = estado.velocidad,
	})
end

-- activo una tanda de preguntas al entrar a un arco
local function iniciarTandaArco(jugador, estado)
	estado.enArco = true
	estado.pendientesArco = PREGUNTAS_POR_ARCO
	enviarPregunta(jugador)
end

-- sueldo todas las piezas del carrito a su base principal
local function prepararModeloCarrito(modelo)
	local base = modelo.PrimaryPart or modelo:FindFirstChild("Base")
	if base == nil then
		return nil, nil
	end
	modelo.PrimaryPart = base
	base.Anchored = true
	base.CanCollide = false

	local asiento = modelo:FindFirstChildWhichIsA("Seat", true)
	for _, parte in ipairs(modelo:GetDescendants()) do
		if parte:IsA("BasePart") and parte ~= base then
			parte.Anchored = false
			parte.CanCollide = false
			parte.Massless = true
			local soldadura = Instance.new("WeldConstraint")
			soldadura.Part0 = base
			soldadura.Part1 = parte
			soldadura.Parent = base
		end
	end

	return base, asiento
end

-- termino el recorrido y dejo al jugador en la meta o en el inicio
local function terminarRecorrido(jugador, llegoMeta)
	local estado = activos[jugador.UserId]
	if estado == nil then
		return
	end
	activos[jugador.UserId] = nil

	TrenPregunta:FireClient(jugador, {
		accion = "cerrar",
		felicidades = llegoMeta,
	})

	local personaje = jugador.Character
	local humanoide = personaje and personaje:FindFirstChildOfClass("Humanoid")
	if humanoide then
		humanoide.Sit = false
		humanoide.JumpHeight = 7.2
		humanoide.JumpPower = 50
	end

	if estado.carrito then
		estado.carrito:Destroy()
	end

	task.wait(0.15)
	if personaje then
		if llegoMeta then
			personaje:PivotTo(obtenerCFrame(meta) + Vector3.new(0, 4, 0))
		else
			personaje:PivotTo(obtenerCFrame(botonCarrito) + Vector3.new(0, 4, -6))
		end
	end
end

-- subo al jugador a un carrito nuevo y arranco su recorrido
local function iniciarRecorrido(jugador)
	if activos[jugador.UserId] then
		return
	end
	if #puntosRiel < 2 then
		warn("faltan Punto1, Punto2... en TrenSolitario.Riel")
		return
	end

	local personaje = jugador.Character
	local humanoide = personaje and personaje:FindFirstChildOfClass("Humanoid")
	if humanoide == nil or humanoide.Health <= 0 then
		return
	end

	local carrito = carritoBase:Clone()
	carrito.Name = "Carrito_" .. jugador.Name
	carrito.Parent = carpetaTren

	local base, asiento = prepararModeloCarrito(carrito)
	if base == nil or asiento == nil then
		carrito:Destroy()
		warn("CarritoBase necesita PrimaryPart y un Seat")
		return
	end

	-- coloco el carrito en el primer punto mirando al segundo
	local inicio = puntosRiel[1].Position + Vector3.new(0, 1.5, 0)
	local siguiente = puntosRiel[2].Position + Vector3.new(0, 1.5, 0)
	carrito:PivotTo(CFrame.lookAt(inicio, siguiente))

	humanoide.JumpHeight = 0
	humanoide.JumpPower = 0
	asiento:Sit(humanoide)

	activos[jugador.UserId] = {
		jugador = jugador,
		carrito = carrito,
		posicion = inicio,
		indicePunto = 2,
		velocidad = VELOCIDAD_INICIAL,
		pregunta = nil,
		preguntaId = 0,
		esperando = false,
		enArco = false,
		pendientesArco = 0,
		vistas = {},
		activados = {},
		arcosVisitados = {},
	}
end

-- recibo la respuesta o salida del jugador
TrenRespuesta.OnServerEvent:Connect(function(jugador, datos)
	local estado = activos[jugador.UserId]
	if estado == nil or type(datos) ~= "table" then
		return
	end

	if datos.accion == "salir" then
		terminarRecorrido(jugador, false)
		return
	end

	if not estado.esperando or estado.pregunta == nil then
		return
	end

	local opcion = datos.opcion
	if type(opcion) ~= "number" or opcion < 1 or opcion > #estado.pregunta.opciones then
		return
	end

	estado.esperando = false
	estado.pendientesArco -= 1
	local faltan = estado.pendientesArco
	local acerto = opcion == estado.pregunta.correcta

	if acerto then
		estado.velocidad = math.min(VELOCIDAD_MAXIMA, estado.velocidad + SUBIDA_ACIERTO)
	else
		estado.velocidad = math.max(VELOCIDAD_MINIMA, estado.velocidad - BAJADA_FALLO)
	end

	local idActual = estado.preguntaId
	TrenPregunta:FireClient(jugador, {
		accion = "resultado",
		correcta = estado.pregunta.correcta,
		explicacion = estado.pregunta.explicacion,
		velocidad = estado.velocidad,
	})

	-- si quedan preguntas en este arco mando la siguiente y si no arranco el carrito
	task.delay(2.2, function()
		if activos[jugador.UserId] ~= estado or estado.preguntaId ~= idActual then
			return
		end

		if faltan > 0 then
			enviarPregunta(jugador)
		else
			estado.enArco = false
			TrenPregunta:FireClient(jugador, { accion = "cerrar" })
		end
	end)
end)

-- avanzo los carritos activos solo cuando no estan respondiendo en un arco
RunService.Heartbeat:Connect(function(dt)
	for _, estado in pairs(activos) do
		local jugador = estado.jugador
		local personaje = jugador.Character
		local humanoide = personaje and personaje:FindFirstChildOfClass("Humanoid")

		if jugador.Parent == nil or humanoide == nil or humanoide.Health <= 0 then
			terminarRecorrido(jugador, false)
		else
			local objetivoParte = puntosRiel[estado.indicePunto]
			if objetivoParte == nil then
				terminarRecorrido(jugador, true)
			else
				-- reviso si el carrito pasa cerca de un arco de preguntas
				if not estado.enArco and #listaArcos > 0 then
					for _, arco in ipairs(listaArcos) do
						if not estado.arcosVisitados[arco.objeto] then
							local distArco = (arco.posicion - estado.posicion).Magnitude
							if distArco <= 16 then
								estado.arcosVisitados[arco.objeto] = true
								iniciarTandaArco(jugador, estado)
								break
							end
						end
					end
				end

				-- solo muevo el carrito si no esta frenado respondiendo preguntas
				if not estado.enArco then
					local objetivo = objetivoParte.Position + Vector3.new(0, 1.5, 0)
					local direccion = objetivo - estado.posicion
					local distancia = direccion.Magnitude
					local paso = estado.velocidad * dt

					if distancia <= paso then
						estado.posicion = objetivo

						-- respaldo por puntos si no hubo arcos en el mapa
						if #listaArcos == 0 and checkpoints[estado.indicePunto] and not estado.activados[estado.indicePunto] then
							estado.activados[estado.indicePunto] = true
							iniciarTandaArco(jugador, estado)
						end

						estado.indicePunto += 1
						if estado.indicePunto > #puntosRiel then
							terminarRecorrido(jugador, true)
						end
					elseif distancia > 0.01 then
						local nuevaPos = estado.posicion + direccion.Unit * paso
						estado.carrito:PivotTo(CFrame.lookAt(nuevaPos, objetivo))
						estado.posicion = nuevaPos
					end
				end
			end
		end
	end
end)

-- conecto el boton del suelo con ProximityPrompt
local soportePrompt = botonCarrito:IsA("BasePart") and botonCarrito or botonCarrito:FindFirstChildWhichIsA("BasePart", true)
local prompt = soportePrompt:FindFirstChildOfClass("ProximityPrompt")
if prompt == nil then
	prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Subir al tren"
	prompt.ObjectText = "Modo Solitario"
	prompt.HoldDuration = 0
	prompt.Parent = soportePrompt
end

prompt.Triggered:Connect(function(jugador)
	iniciarRecorrido(jugador)
end)

Players.PlayerRemoving:Connect(function(jugador)
	terminarRecorrido(jugador, false)
end)