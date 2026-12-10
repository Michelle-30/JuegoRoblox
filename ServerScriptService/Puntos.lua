local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage:WaitForChild("Config"))

local Puntos = {}

-- guardo los puntos y la racha de cada jugador
local datos = {}

-- decido el multiplicador segun la racha de aciertos
local function multiplicadorDeRacha(racha)
	if racha >= 5 then
		return 2
	end
	if racha >= 3 then
		return 1.5
	end
	return 1
end

-- empiezo la partida con todos en cero
function Puntos.Reiniciar(jugadores)
	datos = {}
	for _, jugador in ipairs(jugadores) do
		datos[jugador.UserId] = { total = 0, racha = 0 }
	end
end

-- regreso los datos de un jugador
function Puntos.Obtener(jugador)
	return datos[jugador.UserId]
end

-- calculo los puntos de una ronda
function Puntos.Calcular(jugador, acerto, tiempo)
	local info = datos[jugador.UserId]
	if info == nil then
		return nil
	end

	-- si fallo la racha se reinicia
	if not acerto then
		info.racha = 0
		return { ganados = 0, total = info.total, racha = 0, multiplicador = 1 }
	end

	info.racha += 1
	local multiplicador = multiplicadorDeRacha(info.racha)

	-- entre mas rapido responde mas bonus se lleva
	local rapidez = math.clamp(1 - tiempo / Config.TiempoPregunta, 0, 1)
	local ganados = math.floor((Config.PuntosBase + Config.PuntosBonusRapidez * rapidez) * multiplicador)
	info.total += ganados

	return { ganados = ganados, total = info.total, racha = info.racha, multiplicador = multiplicador }
end

-- armo la lista de jugadores ordenada de mayor a menor puntaje
function Puntos.Ranking()
	local lista = {}
	for userId, info in pairs(datos) do
		local jugador = Players:GetPlayerByUserId(userId)
		if jugador then
			table.insert(lista, { userId = userId, nombre = jugador.DisplayName, total = info.total })
		end
	end

	table.sort(lista, function(a, b)
		return a.total > b.total
	end)
	return lista
end

return Puntos
