local Temas = {}

-- cada tema tiene nombre dificultad categoria y el contexto que la IA debe usar
Temas.Lista = {
	-- temas faciles
	{
		nombre = "Variables y tipos de datos básicos",
		dificultad = "facil",
		categoria = "programacion",
		contexto = "Una variable almacena un valor en memoria con un nombre. Los tipos fundamentales son enteros (int), decimales (float), cadenas de texto (string) y booleanos (bool: verdadero o falso).",
	},
	{
		nombre = "Estructuras condicionales (if, else)",
		dificultad = "facil",
		categoria = "programacion",
		contexto = "Las condicionales permiten tomar decisiones ejecutando un bloque de código solo cuando se cumple una condición lógica usando operadores como ==, !=, <, >, and, or y not.",
	},
	{
		nombre = "Ciclos o bucles (for y while)",
		dificultad = "facil",
		categoria = "programacion",
		contexto = "Los bucles repiten instrucciones sin duplicar código. El ciclo for se usa al recorrer una lista o repetir un número conocido de veces; while repite mientras una condición sea verdadera.",
	},
	{
		nombre = "Funciones y parámetros",
		dificultad = "facil",
		categoria = "programacion",
		contexto = "Una función es un bloque reutilizable que realiza una tarea específica. Puede recibir datos de entrada llamados parámetros y devolver un resultado mediante return.",
	},
	{
		nombre = "Arreglos o listas en programación",
		dificultad = "facil",
		categoria = "programacion",
		contexto = "Una lista o arreglo guarda varios elementos ordenados bajo una misma variable. Cada elemento se accede mediante su índice, que en la mayoría de lenguajes empieza en 0.",
	},
	{
		nombre = "Fases del ciclo de vida del software",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "El desarrollo de software sigue fases principales: análisis de requisitos, diseño, implementación o desarrollo, pruebas o testeo, despliegue en producción y mantenimiento continuo.",
	},
	{
		nombre = "Fase de análisis de requisitos",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "En el análisis se define qué problema resuelve el sistema. Se identifican requisitos funcionales (qué hace el sistema) y no funcionales (rendimiento, seguridad, disponibilidad).",
	},
	{
		nombre = "Fase de diseño de software",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "En el diseño se planifica cómo se construirá el sistema antes de programar: arquitectura general, división en módulos, base de datos, pantallas y diagramas como UML.",
	},
	{
		nombre = "Fase de pruebas o testeo de software",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "El testeo verifica que el software funcione según lo esperado y ayuda a detectar fallos antes de entregarlo al usuario. Incluye pruebas unitarias, de integración y de aceptación.",
	},
	{
		nombre = "Fase de despliegue y mantenimiento",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "El despliegue consiste en publicar la aplicación en un servidor o entorno real para que los usuarios la utilicen. El mantenimiento ocurre después e incluye corregir errores y añadir mejoras.",
	},
	{
		nombre = "Qué es depurar o hacer debug",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "Depurar es encontrar y corregir errores en el código. Se usan puntos de interrupción, ejecución paso a paso, inspección de variables y mensajes de registro (logs). Lo primero es reproducir el error.",
	},
	{
		nombre = "Control de versiones con Git",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "Git permite guardar el historial de cambios del código mediante commits, trabajar en funcionalidades aisladas usando ramas (branches) y fusionar cambios sin sobrescribir el trabajo del equipo.",
	},
	{
		nombre = "Qué es una API y formato JSON",
		dificultad = "facil",
		categoria = "ing_software",
		contexto = "Una API permite que dos programas se comuniquen entre sí enviando peticiones y respuestas. JSON es un formato ligero de texto basado en pares clave-valor para intercambiar datos.",
	},
	{
		nombre = "Qué es un agente de IA",
		dificultad = "facil",
		categoria = "ia",
		contexto = "Un agente es un sistema que percibe su entorno con sensores, decide y actúa sobre él con actuadores para lograr un objetivo. Un agente basado en un LLM usa el modelo para razonar, elegir herramientas y ejecutar varios pasos.",
	},
	{
		nombre = "Qué es un ingeniero de IA y sus responsabilidades",
		dificultad = "facil",
		categoria = "ia",
		contexto = "Un ingeniero de IA construye aplicaciones y sistemas que usan modelos de IA. Sus responsabilidades incluyen integrar modelos mediante APIs, diseñar prompts y flujos, preparar datos, evaluar resultados, desplegar y monitorear el sistema en producción.",
	},

	-- temas medios
	{
		nombre = "Categorías de los patrones de diseño clásicos",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Los patrones clásicos se agrupan en creacionales como Singleton y Factory Method, estructurales como Adapter, y de comportamiento como Observer, Strategy, Command y Memento.",
	},
	{
		nombre = "Patrón Singleton",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Singleton es un patrón creacional que garantiza que una clase tenga una única instancia en toda la aplicación y ofrece un punto de acceso global a ella, útil para configuraciones o conexiones compartidas.",
	},
	{
		nombre = "Patrón Factory Method",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Factory Method es un patrón creacional que define una interfaz o método para crear objetos y deja que las subclases decidan qué clase concreta instanciar, desacoplando la creación del uso.",
	},
	{
		nombre = "Patrón Adapter",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Adapter es un patrón estructural que convierte la interfaz de una clase en otra que el cliente espera, permitiendo que clases con interfaces incompatibles trabajen juntas sin modificar su código original.",
	},
	{
		nombre = "Patrón Observer",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Observer es un patrón de comportamiento que define una dependencia de uno a muchos: un sujeto mantiene una lista de observadores suscritos y los notifica automáticamente cuando cambia su estado.",
	},
	{
		nombre = "Patrón Strategy",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Strategy es un patrón de comportamiento que define una familia de algoritmos o reglas intercambiables encapsulados por separado, permitiendo cambiar de estrategia en tiempo de ejecución.",
	},
	{
		nombre = "Patrón Command",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Command es un patrón de comportamiento que encapsula una petición como un objeto independiente, permitiendo poner acciones en cola, registrarlas o deshacerlas.",
	},
	{
		nombre = "Patrón Memento",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Memento es un patrón de comportamiento que guarda una instantánea del estado interno de un objeto sin romper su encapsulamiento para poder restaurarlo después (como la función deshacer).",
	},
	{
		nombre = "DAO u objeto de acceso a datos",
		dificultad = "medio",
		categoria = "patrones",
		contexto = "Un DAO (Data Access Object) es una capa que separa la lógica de acceso a la base de datos de la lógica de negocio. Ofrece operaciones como crear, leer, actualizar y borrar sin acoplar el resto de la app al motor de datos.",
	},
	{
		nombre = "SDD o desarrollo guiado por especificaciones",
		dificultad = "medio",
		categoria = "ing_software",
		contexto = "Spec Driven Development es desarrollar a partir de especificaciones. Primero se escribe una especificación clara de lo que debe hacer el software, y a partir de ella un asistente de IA genera el código y se valida que la cumpla.",
	},
	{
		nombre = "Conceptos de diseño de sistemas",
		dificultad = "medio",
		categoria = "ing_software",
		contexto = "Conceptos importantes son escalabilidad vertical y horizontal, balanceo de carga, caché, replicación de bases de datos, colas de mensajes, latencia contra rendimiento y microservicios contra monolito.",
	},
	{
		nombre = "Tipos de pruebas y TDD (Test-Driven Development)",
		dificultad = "medio",
		categoria = "ing_software",
		contexto = "Las pruebas unitarias validan funciones aisladas y las de integración comprueban cómo colaboran varios módulos. En TDD se escribe primero una prueba que falla, luego el código mínimo para pasarla y se refactoriza.",
	},
	{
		nombre = "Despliegue moderno: CI/CD y contenedores",
		dificultad = "medio",
		categoria = "ing_software",
		contexto = "CI (Integración Continua) automatiza pruebas cada vez que se sube código; CD (Despliegue Continuo) publica automáticamente los cambios validados. Docker empaqueta la app con sus dependencias.",
	},
	{
		nombre = "Metodologías ágiles vs modelo en Cascada",
		dificultad = "medio",
		categoria = "ing_software",
		contexto = "El modelo en Cascada ejecuta análisis, diseño, código y pruebas de forma secuencial. Las metodologías ágiles como Scrum dividen el trabajo en iteraciones cortas (sprints) con entregas continuas.",
	},
	{
		nombre = "Tipos de agentes inteligentes",
		dificultad = "medio",
		categoria = "ia",
		contexto = "Los tipos clásicos son agente reactivo simple, reactivo basado en modelo, basado en objetivos, basado en utilidad y agente que aprende. Se diferencian en cuánta información del entorno guardan y en cómo deciden.",
	},
	{
		nombre = "Diferencia entre ingeniero de IA y arquitecto de IA",
		dificultad = "medio",
		categoria = "ia",
		contexto = "El ingeniero de IA implementa y construye las soluciones. El arquitecto de IA define la estructura general del sistema, elige tecnologías y se encarga de escalabilidad, seguridad, integración y costos.",
	},
	{
		nombre = "LangChain",
		dificultad = "medio",
		categoria = "ia",
		contexto = "LangChain es un framework para construir aplicaciones con modelos de lenguaje. Ofrece plantillas de prompts, cadenas, memoria, herramientas, recuperadores de información y agentes que conectan el modelo con datos externos.",
	},
	{
		nombre = "Patrones de diseño para agentes de IA",
		dificultad = "medio",
		categoria = "ia",
		contexto = "Patrones comunes en agentes son ReAct que alterna razonar y actuar, reflexión donde el agente revisa su propia respuesta, uso de herramientas, planificación en pasos y sistemas multiagente.",
	},
	{
		nombre = "Programación Orientada a Objetos (POO)",
		dificultad = "medio",
		categoria = "programacion",
		contexto = "En POO una clase es el molde y un objeto es una instancia con atributos y métodos. Sus pilares son encapsulamiento (proteger datos internos), herencia (reutilizar comportamiento), polimorfismo y abstracción.",
	},
	{
		nombre = "Diccionarios y estructuras clave-valor",
		dificultad = "medio",
		categoria = "programacion",
		contexto = "Un diccionario o mapa asocia claves únicas con valores, permitiendo consultar, insertar o actualizar información directamente por su clave sin recorrer toda la colección.",
	},
	{
		nombre = "Manejo de excepciones y errores en ejecución",
		dificultad = "medio",
		categoria = "programacion",
		contexto = "El manejo de excepciones mediante bloques try/catch o try/except permite capturar fallos en tiempo de ejecución (como división entre cero o archivo no encontrado) sin que el programa se cierre abruptamente.",
	},

	-- temas dificiles
	{
		nombre = "Listas e índices en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Operaciones básicas con listas en Python: append, pop, len, índices negativos, slicing [inicio:fin] y recorrido con for.",
	},
	{
		nombre = "Diccionarios en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Uso de diccionarios clave-valor en Python: asignar claves, consultar con .get(), verificar existencia con 'in' y recorrer .items().",
	},
	{
		nombre = "Ciclos for, while y acumuladores en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Bucles for con range() o colecciones, bucles while con condición de parada, contadores, sumatorias y uso de break o continue.",
	},
	{
		nombre = "Funciones y retorno de valores en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Definición de funciones con def, parámetros posicionales o con valor por defecto, y diferencia entre devolver un resultado con return frente a imprimirlo con print.",
	},
	{
		nombre = "Manejo básico de cadenas (strings) en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Métodos comunes de texto en Python: split(), join(), strip(), lower(), upper(), replace() y f-strings.",
	},
	{
		nombre = "Condicionales y lógica booleana en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Estructuras if, elif, else, operadores de comparación (==, !=, <, >=) y operadores lógicos (and, or, not).",
	},
	{
		nombre = "Comprensión de listas en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "List comprehensions simples para transformar o filtrar elementos en una sola línea, por ejemplo [x * 2 for x in lista if x > 0].",
	},
	{
		nombre = "Excepciones básicas con try y except en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Identificar qué excepción ocurre o cómo capturarla con try/except: IndexError, KeyError, ZeroDivisionError o ValueError.",
	},
	{
		nombre = "Encontrar el error en código Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Fragmentos cortos de Python con un error típico como un índice fuera de rango, una comparación con = en lugar de ==, una variable sin inicializar o un ciclo infinito.",
	},
	{
		nombre = "Funciones integradas básicas en Python",
		dificultad = "dificil",
		categoria = "codigo",
		contexto = "Uso práctico de funciones integradas como len(), sum(), max(), min(), enumerate() y zip() sobre listas pequeñas.",
	},
}

-- reparto de categorias por dificultad
local cuotas = {
	facil = { "programacion", "ing_software", "ia" },
	medio = { "patrones", "ing_software", "ia", "programacion" },
	dificil = { "codigo" },
}

-- guardo los ultimos temas usados para no repetirlos seguido
local usados = { facil = {}, medio = {}, dificil = {} }

-- elijo un tema al azar de una categoria sin repetir los recientes
local function elegirDeCategoria(dificultad, categoria, loteUsados)
	local candidatos = {}
	for _, tema in ipairs(Temas.Lista) do
		if tema.dificultad == dificultad
			and tema.categoria == categoria
			and not loteUsados[tema.nombre]
			and not usados[dificultad][tema.nombre] then
			table.insert(candidatos, tema)
		end
	end

	-- si ya salieron todos los de esa categoria reinicio su historial
	if #candidatos == 0 then
		for _, tema in ipairs(Temas.Lista) do
			if tema.dificultad == dificultad and tema.categoria == categoria then
				usados[dificultad][tema.nombre] = nil
				if not loteUsados[tema.nombre] then
					table.insert(candidatos, tema)
				end
			end
		end
	end

	if #candidatos == 0 then
		return nil
	end

	local elegido = candidatos[math.random(1, #candidatos)]
	usados[dificultad][elegido.nombre] = true
	loteUsados[elegido.nombre] = true
	return elegido
end

-- elijo temas distintos y balanceados de una dificultad
function Temas.Elegir(dificultad, cantidad)
	local listaCuotas = cuotas[dificultad]
	if listaCuotas == nil then
		return {}
	end

	local loteUsados = {}
	local elegidos = {}

	for numero = 1, cantidad do
		local categoria = listaCuotas[((numero - 1) % #listaCuotas) + 1]
		local tema = elegirDeCategoria(dificultad, categoria, loteUsados)
		if tema then
			table.insert(elegidos, tema)
		end
	end

	-- mezclo los elegidos
	for i = #elegidos, 2, -1 do
		local j = math.random(1, i)
		elegidos[i], elegidos[j] = elegidos[j], elegidos[i]
	end

	return elegidos
end

return Temas