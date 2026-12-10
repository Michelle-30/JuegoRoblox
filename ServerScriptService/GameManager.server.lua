local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage:WaitForChild("Config"))
local Banco = require(ServerScriptService:WaitForChild("BancoRespaldo"))
local Puntos = require(ServerScriptService:WaitForChild("Puntos"))
local PreguntasIA = require(ServerScriptService:WaitForChild("PreguntasIA"))
local Eventos = ReplicatedStorage:WaitForChild("Eventos")
local sala = workspace:WaitForChild("Sala")
local estaciones = sala:WaitForChild("Estaciones")

-- guardo la pregunta activa y las respuestas de los jugadores
local preguntaActual = nil
local momentoInicio = 0
local respuestas = {}

-- guardo los jugadores que se sentaron a tiempo
local participantes = {}

-- guardo las preguntas de la IA que ya estan listas
local colas = { facil = {}, medio = {}, dificil = {} }
local preparando = false

-- calculo los limites de la sala para saber quien esta adentro
local function obtenerLimitesSala()
	local minX, minY, minZ = math.huge, math.huge, math.huge
	local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge

	for _, parte in ipairs(sala:GetDescendants()) do
		if parte:IsA("BasePart") then
			local pos = parte.Position
			local mitad = parte.Size * 0.5
			minX = math.min(minX, pos.X - mitad.X)
			minY = math.min(minY, pos.Y - mitad.Y)
			minZ = math.min(minZ, pos.Z - mitad.Z)
			maxX = math.max(maxX, pos.X + mitad.X)
			maxY = math.max(maxY, pos.Y + mitad.Y)
			maxZ = math.max(maxZ, pos.Z + mitad.Z)
		end
	end

	return Vector3.new(minX, minY - 2, minZ), Vector3.new(maxX, maxY + 12, maxZ)
end

local minSala, maxSala = obtenerLimitesSala()

-- reviso si un jugador esta dentro de la sala
local function estaEnSala(jugador)
	local personaje = jugador.Character
	local humanoide = personaje and personaje:FindFirstChildOfClass("Humanoid")
	if humanoide == nil or humanoide.Health <= 0 then
		return false
	end

	if humanoide.SeatPart and humanoide.SeatPart:IsDescendantOf(estaciones) then
		return true
	end

	local raiz = personaje:FindFirstChild("HumanoidRootPart")
	if raiz == nil then
		return false
	end

	local pos = raiz.Position
	return pos.X >= minSala.X and pos.X <= maxSala.X
		and pos.Y >= minSala.Y and pos.Y <= maxSala.Y
		and pos.Z >= minSala.Z and pos.Z <= maxSala.Z
end

-- busco a los jugadores que entraron a la sala
local function jugadoresEnSala()
	local lista = {}
	for _, jugador in ipairs(Players:GetPlayers()) do
		if estaEnSala(jugador) then
			table.insert(lista, jugador)
		end
	end
	return lista
end

-- cuento cuantos jugadores ya respondieron
local function contarRespuestas()
	local total = 0
	for _ in pairs(respuestas) do
		total += 1
	end
	return total
end

-- cuento cuantos participantes siguen en el juego
local function contarParticipantes()
	local total = 0
	for _, jugador in ipairs(Players:GetPlayers()) do
		if participantes[jugador.UserId] then
			total += 1
		end
	end
	return total
end

-- mando un evento solo a los participantes
local function enviarAParticipantes(evento, datos)
	for _, jugador in ipairs(Players:GetPlayers()) do
		if participantes[jugador.UserId] then
			evento:FireClient(jugador, datos)
		end
	end
end

-- busco a los jugadores que estan sentados en una estacion
local function jugadoresSentados()
	local lista = {}
	for _, jugador in ipairs(Players:GetPlayers()) do
		local personaje = jugador.Character
		local humanoide = personaje and personaje:FindFirstChildOfClass("Humanoid")
		local asiento = humanoide and humanoide.SeatPart
		if asiento and asiento:IsDescendantOf(estaciones) then
			table.insert(lista, jugador)
		end
	end
	return lista
end

-- decido la dificultad segun el numero de ronda
local function dificultadDeRonda(numero)
	if numero <= 3 then
		return "facil"
	end
	if numero <= 7 then
		return "medio"
	end
	return "dificil"
end

-- cuento cuantas rondas de una dificultad tiene la partida
local function contarRondas(dificultad)
	local total = 0
	for numero = 1, Config.PreguntasPorPartida do
		if dificultadDeRonda(numero) == dificultad then
			total += 1
		end
	end
	return total
end

-- pido a la IA las preguntas que faltan de cada dificultad
local function prepararPreguntas()
	-- evito pedir dos veces al mismo tiempo
	if preparando then
		return
	end
	preparando = true

	for _, dificultad in ipairs({ "facil", "medio", "dificil" }) do
		local faltan = contarRondas(dificultad) - #colas[dificultad]
		if faltan > 0 then
			-- protejo la peticion para que un error no rompa el juego
			local exito, lote = pcall(PreguntasIA.ObtenerLote, dificultad, faltan)
			if not exito then
				warn("error al pedir preguntas", lote)
				lote = {}
			end

			for _, pregunta in ipairs(lote) do
				table.insert(colas[dificultad], pregunta)
			end
			print("la IA preparo", #lote, "preguntas de dificultad", dificultad)

			-- pausa breve entre peticiones a la IA
			task.wait(2)
		end
	end

	preparando = false
end

-- tomo una pregunta de la IA o del banco de respaldo
local function tomarPregunta(dificultad)
	-- si todavia se estan cargando espero unos segundos
	local espera = 0
	while #colas[dificultad] == 0 and preparando and espera < 10 do
		task.wait(0.5)
		espera += 0.5
	end

	if #colas[dificultad] > 0 then
		return table.remove(colas[dificultad], 1)
	end

	-- si la IA no alcanzo uso el banco de respaldo
	print("uso una pregunta del banco de respaldo")
	return Banco.ObtenerPregunta(dificultad)
end

-- recibo la respuesta de un jugador
Eventos.EnviarRespuesta.OnServerEvent:Connect(function(jugador, opcion)
	-- ignoro si no hay pregunta o si no es participante
	if preguntaActual == nil then
		return
	end
	if not participantes[jugador.UserId] then
		return
	end
	if respuestas[jugador.UserId] then
		return
	end

	-- reviso que la opcion sea un numero valido
	if type(opcion) ~= "number" then
		return
	end
	if opcion ~= math.floor(opcion) then
		return
	end
	if opcion < 1 or opcion > #preguntaActual.opciones then
		return
	end

	-- guardo la opcion y cuanto tardo
	respuestas[jugador.UserId] = {
		opcion = opcion,
		tiempo = os.clock() - momentoInicio,
	}
end)

-- juego una ronda completa
local function jugarRonda(numero)
	local pregunta = tomarPregunta(dificultadDeRonda(numero))
	if pregunta == nil then
		return
	end

	preguntaActual = pregunta
	respuestas = {}
	momentoInicio = os.clock()

	-- mando la pregunta sin la respuesta correcta
	enviarAParticipantes(Eventos.NuevaPregunta, {
		numero = numero,
		texto = pregunta.texto,
		codigo = pregunta.codigo,
		opciones = pregunta.opciones,
		dificultad = pregunta.dificultad,
		tiempo = Config.TiempoPregunta,
	})

	-- espero a que pase el tiempo o a que todos respondan
	while os.clock() - momentoInicio < Config.TiempoPregunta do
		if contarRespuestas() >= contarParticipantes() then
			break
		end
		task.wait(0.2)
	end

	-- cierro la ronda para que ya no entren mas respuestas
	local correcta = pregunta.correcta
	preguntaActual = nil

	-- calculo los puntos de cada participante
	for _, jugador in ipairs(Players:GetPlayers()) do
		if participantes[jugador.UserId] then
			local respuesta = respuestas[jugador.UserId]
			local acerto = respuesta ~= nil and respuesta.opcion == correcta
			local tiempo = respuesta and respuesta.tiempo or Config.TiempoPregunta
			local resultado = Puntos.Calcular(jugador, acerto, tiempo)

			if respuesta == nil then
				print(jugador.Name, "no respondio")
			elseif acerto then
				print(jugador.Name, "acerto en", string.format("%.2f", respuesta.tiempo), "segundos y gano", resultado.ganados)
			else
				print(jugador.Name, "fallo")
			end

			-- le mando a cada jugador sus puntos
			if resultado then
				Eventos.ActualizarPuntos:FireClient(jugador, resultado)
			end
		end
	end

	-- mando el resultado con la explicacion y el ranking
	enviarAParticipantes(Eventos.ResultadoRonda, {
		correcta = correcta,
		explicacion = pregunta.explicacion,
		ranking = Puntos.Ranking(),
	})
end

-- espero a que entren jugadores a la sala y corro la cuenta regresiva
local function esperarInicio()
	while true do
		-- espero a que haya jugadores dentro de la sala
		while #jugadoresEnSala() < Config.MinJugadores do
			task.wait(0.5)
		end

		-- empiezo a pedir las preguntas a la IA mientras corre el reloj
		task.spawn(prepararPreguntas)

		-- cuenta regresiva visible solo para quienes estan dentro de la sala
		local cancelado = false
		for segundos = Config.TiempoLobby, 1, -1 do
			if #jugadoresEnSala() < Config.MinJugadores then
				cancelado = true
				break
			end

			for _, jugador in ipairs(Players:GetPlayers()) do
				if estaEnSala(jugador) then
					Eventos.CuentaRegresiva:FireClient(jugador, segundos)
				else
					Eventos.CuentaRegresiva:FireClient(jugador, 0)
				end
			end
			task.wait(1)
		end

		Eventos.CuentaRegresiva:FireAllClients(0)

		if not cancelado then
			local sentados = jugadoresSentados()
			if #sentados >= Config.MinJugadores then
				return sentados
			end
			print("no hay suficientes jugadores sentados")
		end
	end
end

-- juego todas las rondas de la partida
local function jugarPartida(sentados)
	-- empiezo los puntos en cero
	Puntos.Reiniciar(sentados)

	-- marco a los jugadores sentados como participantes
	for _, jugador in ipairs(sentados) do
		participantes[jugador.UserId] = true
		local humanoide = jugador.Character and jugador.Character:FindFirstChildOfClass("Humanoid")
		if humanoide then
			humanoide.JumpHeight = 0
			humanoide.JumpPower = 0
		end
	end

	for numero = 1, Config.PreguntasPorPartida do
		if contarParticipantes() == 0 then
			break
		end
		jugarRonda(numero)
		-- pausa entre preguntas para ver la explicacion y el ranking
		task.wait(8)
	end

	-- imprimo los puntos finales de cada jugador
	for _, jugador in ipairs(Players:GetPlayers()) do
		local info = Puntos.Obtener(jugador)
		if info then
			print(jugador.Name, "termino con", info.total, "puntos")
		end
	end

	-- al terminar les devuelvo el salto
	for _, jugador in ipairs(Players:GetPlayers()) do
		local humanoide = jugador.Character and jugador.Character:FindFirstChildOfClass("Humanoid")
		if humanoide then
			humanoide.JumpHeight = 7.2
			humanoide.JumpPower = 50
		end
	end

	-- aviso a los participantes que la partida termino y les mando el ranking final
	enviarAParticipantes(Eventos.PodioFinal, { ranking = Puntos.Ranking() })
	participantes = {}
	print("la partida termino")

	-- espero unos segundos para que vean el podio
	task.wait(12)
end

-- precargo preguntas al iniciar el servidor
task.spawn(prepararPreguntas)

-- repito partidas una tras otra
while true do
	local sentados = esperarInicio()
	jugarPartida(sentados)
end