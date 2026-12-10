local HttpService = game:GetService("HttpService")
local ServerScriptService = game:GetService("ServerScriptService")

local Temas = require(ServerScriptService:WaitForChild("Temas"))

local PreguntasIA = {}

-- llave para probar en studio y la dejo vacia antes de publicar
local LLAVE_LOCAL = ""

-- nombre del secreto guardado en creator hub
local NOMBRE_SECRETO = "GroqKey"

-- direccion y modelo que voy a usar
local URL = "https://api.groq.com/openai/v1/chat/completions"
local MODELO = "openai/gpt-oss-120b"

-- guia de cada dificultad
local guias = {
	facil = "preguntas de conceptos básicos sobre programación, fases del software e inteligencia artificial, todas de tipo concepto",
	medio = "preguntas de comparación y aplicación de conceptos sobre patrones de diseño, ingeniería de software, agentes de IA y programación orientada a objetos, todas de tipo concepto y sin código",
	dificil = "preguntas de código Python básico y general (sin patrones de diseño), la mitad para completar un hueco marcado con ______ y la otra mitad para predecir la salida o encontrar el error, todas de tipo codigo, y en las de completar el hueco la respuesta nunca debe aparecer escrita en el enunciado",
}

-- uso la llave local si la puse y si no el secreto
local function obtenerAutorizacion()
	-- si hay llave local la uso primero
	if LLAVE_LOCAL ~= "" and LLAVE_LOCAL ~= "tu_llave" then
		print("uso la llave local")
		return "Bearer " .. LLAVE_LOCAL
	end

	-- si no hay llave local pruebo con el secreto
	local exito, secreto = pcall(function()
		return HttpService:GetSecret(NOMBRE_SECRETO):AddPrefix("Bearer ")
	end)
	if exito then
		print("uso el secreto")
		return secreto
	end
	return nil
end

-- armo el mensaje que le mando a la IA
local function armarPrompt(dificultad, listaTemas)
	-- armo la lista de temas con su contexto
	local detalle = {}
	for numero, tema in ipairs(listaTemas) do
		table.insert(detalle, numero .. ". [" .. tema.categoria .. "] " .. tema.nombre .. ": " .. tema.contexto)
	end

	return "Genera " .. #listaTemas .. " preguntas de opción múltiple en español para un juego sobre programación, ingeniería de software e inteligencia artificial. "
		.. "Haz exactamente una pregunta por cada tema de esta lista y no uses temas fuera de ella:\n"
		.. table.concat(detalle, "\n") .. "\n"
		.. "Dificultad " .. dificultad .. ": " .. guias[dificultad] .. ". "
		.. "Apóyate en el contexto de cada tema sin copiarlo literalmente y no inventes datos. "
		.. "Responde solo con un objeto JSON con la clave \"preguntas\" que contenga el arreglo, sin texto extra y sin markdown. "
		.. "Cada elemento tiene tipo, texto, codigo si corresponde, opciones (arreglo de 4 strings), correcta (índice entero de la opción correcta, entre 1 y 4) y explicacion. El servidor asigna dificultad. "
		.. "Reglas obligatorias: las cuatro opciones tienen de 7 a 13 palabras y difieren como máximo 15 caracteres; nunca hagas la correcta más larga ni más detallada. "
		.. "Los distractores son errores conceptuales frecuentes de estudiantes de ingeniería, técnicamente creíbles y sin opciones absurdas. "
		.. "Las cuatro opciones comienzan con la misma estructura gramatical y conservan un tono formal paralelo. "
		.. "Distribuye las respuestas correctas de forma equilibrada entre los índices 1, 2, 3 y 4; correcta debe señalar el índice real en opciones."
		.. "Si hay código debe ser únicamente Python básico, corto, de máximo 8 líneas y con saltos de línea \\n."
end

-- hago la peticion a la IA y regreso el texto que contesto
local function pedirIA(prompt)
	local autorizacion = obtenerAutorizacion()
	if autorizacion == nil then
		warn("no hay llave para la IA")
		return nil
	end

	-- protejo la peticion para que un error no rompa el juego
	local exito, respuesta = pcall(function()
		return HttpService:RequestAsync({
			Url = URL,
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
				["Authorization"] = autorizacion,
			},
			Body = HttpService:JSONEncode({
				model = MODELO,
				messages = {
					{ role = "system", content = "Eres un generador de preguntas de programación, ingeniería de software e inteligencia artificial. Responde únicamente con JSON válido bajo la clave preguntas. Reglas obligatorias: 1) las cuatro opciones tienen longitud parecida, idealmente de 7 a 13 palabras, con la correcta no más larga ni detallada; 2) los tres distractores son errores conceptuales frecuentes de estudiantes de ingeniería, plausibles y técnicos, sin opciones absurdas; 3) todas las opciones empiezan con la misma estructura gramatical y mantienen tono formal paralelo; 4) distribuye equilibradamente la respuesta correcta entre índices 1 a 4 en el lote y correcta debe apuntar al índice real en opciones." },
					{ role = "user", content = prompt },
				},
				temperature = 0.8,
				max_completion_tokens = 4096,
				reasoning_effort = "low",
				response_format = { type = "json_object" },
			}),
		})
	end)

	if not exito then
		warn("fallo la peticion a la IA", respuesta)
		return nil
	end

	if not respuesta.Success then
		warn("la IA respondio con error", respuesta.StatusCode, respuesta.Body)
		return nil
	end

	-- saco el texto de la respuesta
	local exitoTexto, texto = pcall(function()
		local datos = HttpService:JSONDecode(respuesta.Body)
		return datos.choices[1].message.content
	end)

	if not exitoTexto or type(texto) ~= "string" or texto == "" then
		warn("no pude leer la respuesta de la IA")
		return nil
	end
	return texto
end

-- saco la lista de preguntas del JSON
local function extraerLista(texto)
	local exito, datos = pcall(function()
		return HttpService:JSONDecode(texto)
	end)
	if exito and type(datos) == "table" then
		if type(datos.preguntas) == "table" then
			return datos.preguntas
		end
		if #datos > 0 then
			return datos
		end
	end

	-- respaldo por si viene envuelto en texto extra
	local inicio = string.find(texto, "[", 1, true)
	local fin = nil
	for posicion = #texto, 1, -1 do
		if string.sub(texto, posicion, posicion) == "]" then
			fin = posicion
			break
		end
	end

	if inicio and fin then
		local ok, lista = pcall(function()
			return HttpService:JSONDecode(string.sub(texto, inicio, fin))
		end)
		if ok and type(lista) == "table" then
			return lista
		end
	end

	return nil
end

-- arreglo detalles de la pregunta antes de revisarla
local function normalizar(item)
	-- si el tipo no es valido lo deduzco por el codigo
	if item.tipo ~= "codigo" and item.tipo ~= "concepto" then
		if type(item.codigo) == "string" and item.codigo ~= "" then
			item.tipo = "codigo"
		else
			item.tipo = "concepto"
		end
	end
end

-- reviso que la pregunta tenga todo lo necesario
local function validarPregunta(item)
	if type(item) ~= "table" then
		return false
	end
	if type(item.texto) ~= "string" or string.find(item.texto, "%S") == nil then
		return false
	end
	if type(item.explicacion) ~= "string" then
		return false
	end
	if type(item.correcta) ~= "number" or item.correcta ~= math.floor(item.correcta)
		or item.correcta < 1 or item.correcta > 4 then
		return false
	end
	if type(item.opciones) ~= "table" then
		return false
	end

	local cantidadOpciones = 0
	for indice, opcion in pairs(item.opciones) do
		if type(indice) ~= "number" or indice ~= math.floor(indice) or indice < 1 or indice > 4 then
			return false
		end
		if type(opcion) ~= "string" or string.find(opcion, "%S") == nil then
			return false
		end
		cantidadOpciones += 1
	end
	if cantidadOpciones ~= 4 then
		return false
	end
	return true
end

-- mezcla distractores y equilibra la posición correcta dentro del lote
local function mezclarOpciones(opciones, indiceCorrecta, posicionFinal)
	local correcta = opciones[indiceCorrecta]
	local distractores = {}
	for indice, opcion in ipairs(opciones) do
		if indice ~= indiceCorrecta then
			table.insert(distractores, opcion)
		end
	end

	for i = #distractores, 2, -1 do
		local j = math.random(1, i)
		distractores[i], distractores[j] = distractores[j], distractores[i]
	end

	local lista = {}
	local siguienteDistractor = 1
	for posicion = 1, 4 do
		if posicion == posicionFinal then
			lista[posicion] = correcta
		else
			lista[posicion] = distractores[siguienteDistractor]
			siguienteDistractor += 1
		end
	end
	return lista, posicionFinal
end

-- pido un lote de preguntas ya listas para usar en el juego
function PreguntasIA.ObtenerLote(dificultad, cantidad)
	if guias[dificultad] == nil then
		warn("dificultad no valida", dificultad)
		return {}
	end

	-- elijo los temas del lote
	local listaTemas = Temas.Elegir(dificultad, cantidad + 2)
	if #listaTemas == 0 then
		warn("no hay temas para la dificultad", dificultad)
		return {}
	end

	local prompt = armarPrompt(dificultad, listaTemas)

	for intento = 1, 2 do
		local texto = pedirIA(prompt)
		if texto ~= nil then
			local lista = extraerLista(texto)
			if lista ~= nil then
				-- me quedo solo con las preguntas validas
				local preguntas = {}
				for _, item in ipairs(lista) do
					if type(item) == "table" then
						normalizar(item)
					end

					if validarPregunta(item) then
						local posicionCorrecta = (#preguntas % 4) + 1
						local opciones, correcta = mezclarOpciones(item.opciones, item.correcta, posicionCorrecta)
						table.insert(preguntas, {
							tipo = item.tipo,
							dificultad = dificultad,
							texto = item.texto,
							codigo = item.tipo == "codigo" and item.codigo or nil,
							opciones = opciones,
							correcta = correcta,
							explicacion = item.explicacion,
						})
					end
				end

				if #preguntas > 0 then
					return preguntas
				end
			else
				warn("la IA no regreso una lista")
			end
		end

		if intento == 1 then
			task.wait(1)
		end
	end

	return {}
end

return PreguntasIA