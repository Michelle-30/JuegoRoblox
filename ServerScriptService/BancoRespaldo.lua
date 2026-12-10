local Banco = {}

-- cada pregunta tiene tipo dificultad texto opciones correcta y explicacion
-- correcta es el numero de la opcion que esta bien
local preguntas = {
	-- preguntas faciles
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Qué tipo de dato se utiliza para almacenar únicamente valores verdadero o falso?",
		opciones = { "Almacenar cantidades enteras sin componentes fraccionarios en memoria.", "Representar estados lógicos mediante valores verdadero o falso.", "Almacenar texto mediante secuencias de caracteres codificados en memoria.", "Representar magnitudes aproximadas mediante números de punto flotante." },
		correcta = 2,
		explicacion = "El tipo booleano representa dos estados lógicos posibles: true o false",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Cuál es el índice del primer elemento de una lista en la mayoría de los lenguajes?",
		opciones = { "Iniciar el índice de una lista desde cero.", "Iniciar el primer índice de una lista desde uno.", "Iniciar el primer índice de una lista desde menos uno.", "Iniciar el índice usando la longitud total disponible." },
		correcta = 1,
		explicacion = "La indexación comienza en 0, por lo que el primer elemento está en la posición 0",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Para qué sirve la instrucción return dentro de una función?",
		opciones = { "Finalizar la iteración actual y continuar el ciclo contenedor.", "Actualizar un estado global sin devolver ningún valor calculado.", "Entregar un valor al contexto que invocó la función.", "Suspender la función conservando su estado para reanudar después." },
		correcta = 3,
		explicacion = "return finaliza la ejecución de la función y entrega el valor calculado",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿En qué fase del ciclo de vida del software se definen los requisitos funcionales y no funcionales?",
		opciones = { "Definir casos de prueba para validar requisitos antes del despliegue.", "Definir requisitos funcionales y restricciones antes del diseño.", "Definir componentes técnicos y contratos durante la fase de diseño.", "Definir correcciones posteriores al lanzamiento durante el mantenimiento." },
		correcta = 2,
		explicacion = "Durante el análisis se levantan y documentan las necesidades que el sistema debe cumplir",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Cuál es el objetivo principal de la fase de pruebas o testeo?",
		opciones = { "Verificar requisitos y detectar defectos antes de liberar software.", "Optimizar consultas SQL reduciendo lecturas y bloqueos concurrentes.", "Implementar módulos reutilizables siguiendo contratos previamente definidos.", "Desplegar artefactos versionados en entornos de producción controlados." },
		correcta = 1,
		explicacion = "El testeo comprueba el comportamiento del código para corregir errores antes de entregarlo",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Qué ocurre durante la fase de despliegue?",
		opciones = { "Integrar cambios revisados en la rama principal del repositorio.", "Ejecutar pruebas automatizadas aisladas sobre unidades de código.", "Publicar versiones probadas para habilitar uso en producción.", "Configurar esquemas y migraciones para persistir datos transaccionales." },
		correcta = 3,
		explicacion = "El despliegue pone la versión lista del software en un entorno accesible para los usuarios",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Qué es un agente de IA?",
		opciones = { "Persistir registros usando tablas con esquemas relacionales normalizados.", "Percibir el entorno y ejecutar acciones orientadas a objetivos.", "Transformar solicitudes mediante reglas estáticas predefinidas de negocio.", "Renderizar componentes visuales usando bibliotecas gráficas especializadas." },
		correcta = 2,
		explicacion = "Un agente percibe su entorno con sensores y actúa sobre él con actuadores para cumplir un objetivo",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Cuál es una responsabilidad típica de un ingeniero de IA?",
		opciones = { "Diseñar circuitos electrónicos y validar señales en placas.", "Administrar redes y monitorear servidores de producción.", "Integrar modelos de IA y desplegarlos en productos.", "Conciliar registros y auditar transacciones contables también." },
		correcta = 3,
		explicacion = "El ingeniero de IA construye sistemas que usan modelos, los integra, los evalúa y los despliega",
	},

	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Qué representa una variable dentro de un programa?",
		opciones = { "Referenciar valores mediante nombres durante la ejecución del programa.", "Reservar un bloque fijo de memoria durante la compilación del programa.", "Definir métodos reutilizables dentro de clases organizadas del programa.", "Persistir registros transaccionales dentro de tablas relacionales normalizadas." },
		correcta = 1,
		explicacion = "Una variable vincula un nombre con un valor que el programa puede consultar o modificar.",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Para qué se usa un ciclo for al recorrer colecciones?",
		opciones = { "Evaluar una condición booleana antes de cada iteración del bloque.", "Aplicar transformaciones funcionales a elementos de una colección iterable.", "Detener procesos recursivos mediante una condición evaluada en cada llamada.", "Recorrer cada elemento iterable y ejecutar su bloque asociado." },
		correcta = 4,
		explicacion = "Un ciclo for itera sobre una colección y ejecuta el bloque para cada elemento.",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Qué registra normalmente el comando git commit?",
		opciones = { "Registrar una rama paralela para aislar cambios durante el desarrollo.", "Registrar la integración de ramas con resolución explícita de conflictos.", "Registrar el envío seguro de objetos al repositorio remoto centralizado.", "Registrar una instantánea de cambios preparados dentro del historial." },
		correcta = 4,
		explicacion = "Un commit guarda en el historial local una instantánea de los cambios preparados.",
	},
	{
		tipo = "concepto",
		dificultad = "facil",
		texto = "¿Qué garantiza una clave primaria en una tabla relacional?",
		opciones = { "Identificar una columna que permite valores duplicados entre filas.", "Identificar columnas para indexar consultas frecuentes en tablas.", "Identificar referencias para conectar tablas sin clave primaria.", "Identificar cada fila usando un valor único y no nulo." },
		correcta = 4,
		explicacion = "La clave primaria identifica cada registro de forma única y no admite valores nulos.",
	},
	-- preguntas medias
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué patrón de diseño garantiza que una clase tenga una única instancia?",
		opciones = { "Crear objetos especializados mediante métodos de fábrica encapsulados.", "Notificar observadores cuando cambia el estado del sujeto observado.", "Mantener una única instancia compartida con acceso centralizado.", "Extender responsabilidades con envoltorios compatibles sin modificar clases." },
		correcta = 3,
		explicacion = "Singleton asegura una sola instancia de la clase y da un punto de acceso global a ella",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué patrón define una dependencia de uno a muchos para notificar cambios de estado?",
		opciones = { "Adaptar interfaces incompatibles mediante un objeto de conversión.", "Guardar estados previos para restaurarlos en etapas posteriores.", "Notificar a suscriptores cuando cambia el estado observable.", "Garantizar una instancia compartida durante toda la ejecución." },
		correcta = 3,
		explicacion = "En Observer un sujeto notifica a todos sus observadores cuando cambia",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Cuál es el propósito del patrón Factory Method?",
		opciones = { "Delegar creación de objetos a subclases mediante métodos propios.", "Observar cambios notificando suscriptores registrados por cada evento.", "Envolver objetos para agregar responsabilidades sin alterar su clase.", "Adaptar interfaces existentes para satisfacer contratos esperados por clientes." },
		correcta = 1,
		explicacion = "Factory Method encapsula la instanciación para crear distintos objetos según se necesite",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué hace el patrón Adapter?",
		opciones = { "Delegar la creación de familias de objetos mediante una fábrica.", "Traducir una interfaz al contrato que requiere el cliente.", "Conservar el estado anterior para facilitar restauraciones controladas.", "Notificar suscriptores cuando cambia el estado de un sujeto." },
		correcta = 2,
		explicacion = "Adapter permite que clases con interfaces incompatibles trabajen juntas",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué es un DAO en el diseño de software?",
		opciones = { "Transportar paquetes entre sistemas mediante protocolos de red estandarizados.", "Renderizar componentes de interfaz usando jerarquías visuales reutilizables.", "Consultar información relacional mediante expresiones SQL tipadas.", "Separar persistencia de datos respecto de la lógica de negocio." },
		correcta = 4,
		explicacion = "El DAO concentra las operaciones con la base de datos para no mezclarlas con la lógica de negocio",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué patrón de agentes de IA alterna entre razonar y actuar?",
		opciones = { "Aplicar una fábrica para instanciar agentes con dependencias.", "Combinar razonamiento y acciones con observaciones sucesivas.", "Notificar observadores cuando cambia el estado interno del agente.", "Usar un singleton para compartir la configuración entre agentes." },
		correcta = 2,
		explicacion = "ReAct combina pasos de razonamiento con acciones como usar herramientas",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Para qué sirve LangChain?",
		opciones = { "Conectar modelos con prompts, herramientas y datos externos.", "Entrenar modelos grandes desde cero usando clústeres de GPU.", "Diseñar esquemas relacionales y ejecutar migraciones versionadas.", "Compilar programas nativos mediante cadenas de herramientas C++." },
		correcta = 1,
		explicacion = "LangChain es un framework con cadenas, memoria, herramientas y agentes para apps con LLM",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "En Programación Orientada a Objetos, ¿qué permite que una clase hija reutilice atributos y métodos de una clase padre?",
		opciones = { "Especializar una subclase reutilizando atributos y métodos heredados.", "Reutilizar atributos y métodos definidos por una clase base.", "Encapsular llamadas recursivas dentro de estructuras serializadas.", "Convertir tipos primitivos mediante compilación dinámica de contratos." },
		correcta = 2,
		explicacion = "La herencia establece una relación entre clase base y subclase para compartir comportamiento",
	},

	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué principio oculta el estado interno y limita su modificación directa?",
		opciones = { "Proteger el estado interno con operaciones de interfaz pública controlada.", "Compartir implementaciones entre subtipos mediante una clase base común reutilizable.", "Sustituir objetos concretos por contratos intercambiables durante la ejecución.", "Separar responsabilidades creando módulos con dependencias unidireccionales." },
		correcta = 1,
		explicacion = "La encapsulación protege el estado y permite acceder a él mediante operaciones definidas.",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué busca principalmente la normalización de una base de datos?",
		opciones = { "Mejorar consultas de lectura creando índices secundarios sobre columnas selectivas.", "Distribuir registros duplicados para acelerar consultas analíticas de gran volumen.", "Reducir redundancia y prevenir anomalías con dependencias estructuradas.", "Replicar tablas completas entre nodos para aumentar disponibilidad de lectura." },
		correcta = 3,
		explicacion = "La normalización organiza dependencias para reducir redundancia y evitar anomalías de actualización.",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué permite el polimorfismo en programación orientada a objetos?",
		opciones = { "Compartir campos privados entre clases sin jerarquía declarada explícitamente.", "Crear instancias únicas mediante constructores globales compartidos centralizados.", "Convertir herencia en composición usando adaptadores explícitos especializados.", "Invocar contratos comunes con implementaciones distintas según objetos." },
		correcta = 4,
		explicacion = "El polimorfismo permite usar una interfaz común con comportamientos específicos de cada tipo.",
	},
	{
		tipo = "concepto",
		dificultad = "medio",
		texto = "¿Qué caracteriza a una operación idempotente en una API?",
		opciones = { "Reintentar solicitudes sin cambiar el resultado final del recurso.", "Procesar eventos una sola vez mediante bloqueo distribuido global.", "Ejecutar cambios en orden según marcas temporales crecientes del sistema.", "Aplicar repetidamente una operación y conservar el mismo efecto." },
		correcta = 4,
		explicacion = "Una operación idempotente conserva el mismo efecto observable aunque se repita con iguales parámetros.",
	},
	-- preguntas dificiles con codigo en python
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué imprime este código en Python?",
		codigo = [[
numeros = [2, 4, 6, 8]
dobles = [n * 2 for n in numeros]
print(dobles[1])]],
		opciones = { "Imprime ocho: Python duplica valores e indexa las listas desde cero.", "Imprime cuatro, confundiendo el índice inicial con la posición consultada.", "Imprime doce, interpretando el índice como valor inicial de búsqueda.", "Imprime dieciséis, seleccionando la última posición disponible de la lista." },
		correcta = 1,
		explicacion = "La comprensión de listas genera [4, 8, 12, 16] y el índice 1 corresponde al valor 8",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "Completa el método del diccionario para evitar un error si la letra aún no existe",
		codigo = [[
conteo = {}
for letra in ["a", "b", "a"]:
    conteo[letra] = conteo.______(letra, 0) + 1
print(conteo["a"])]],
		opciones = { "Usar setdefault conserva valores previos e inserta el valor faltante.", "Usar get devuelve cero cuando la clave todavía no existe.", "Usar pop elimina la clave y luego devuelve su valor almacenado.", "Usar keys devuelve vistas de claves incompatibles con la suma numérica." },
		correcta = 2,
		explicacion = "El método get(clave, 0) devuelve 0 cuando la clave todavía no está en el diccionario",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué imprime este fragmento al recortar y convertir la cadena?",
		codigo = [[
palabra = "ingenieria"
print(palabra[0:4].upper())]],
		opciones = { "Mostrar INGE: el corte excluye el límite superior y upper capitaliza.", "Mostrar INGEN al incluir también el carácter de índice cuatro del texto original.", "Mostrar inge porque upper no modifica la cadena original en esta operación.", "Mostrar un error de índice al recortar una cadena usando límites válidos." },
		correcta = 1,
		explicacion = "El corte [0:4] toma los primeros 4 caracteres ('inge') y upper() los pasa a mayúsculas",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "Completa la función para que devuelva True si el número es par y False si no lo es",
		codigo = [[
def es_par(numero):
    ______

print(es_par(7))]],
		opciones = { "Devolver verdadero cuando el residuo de dividir entre dos sea cero.", "Devolver el cociente entero para detectar números divisibles entre dos.", "Devolver el residuo sin producir un valor booleano para la llamada.", "Devolver verdadero únicamente cuando el número recibido sea exactamente dos." },
		correcta = 1,
		explicacion = "El operador módulo obtiene el residuo de dividir entre 2; si es 0, el número es par",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué ocurre al ejecutar este código con una lista vacía?",
		codigo = [[
def promedio(lista):
    total = 0
    for n in lista:
        total += n
    return total / len(lista)

print(promedio([]))]],
		opciones = { "Retornar cero automáticamente por identidad aditiva de una suma vacía.", "Provocar ZeroDivisionError al dividir el acumulado entre cero.", "Retornar None al finalizar un bucle vacío sin retorno explícito.", "Provocar IndexError al acceder a un elemento inexistente en la lista." },
		correcta = 2,
		explicacion = "Con una lista vacía len vale 0 y dividir entre cero provoca ZeroDivisionError",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Cuál es el valor final que imprime este ciclo while?",
		codigo = [[
x = 1
while x < 10:
    x *= 2
print(x)]],
		opciones = { "Terminar con ocho porque el ciclo detiene antes de la siguiente duplicación.", "Terminar con diez porque la condición limita el máximo antes de actualizar.", "Terminar con dieciséis cuando la condición deja de cumplirse.", "Terminar con doce tras sumar dos en cada repetición del ciclo." },
		correcta = 3,
		explicacion = "La variable x toma los valores 2, 4, 8 y 16; al llegar a 16 deja de cumplirse x < 10",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "Completa el ciclo para obtener tanto el índice como el valor de cada tarea",
		codigo = [[
tareas = ["analizar", "codificar", "probar"]
for i, tarea in ______(tareas):
    print(i, tarea)]],
		opciones = { "Usar range genera índices numéricos sin entregar elementos directamente.", "Usar len obtiene la cantidad total sin asociar posiciones individuales.", "Usar enumerate produce pares de índice y elemento al iterar.", "Usar zip combina iterables paralelos y trunca la secuencia más larga." },
		correcta = 3,
		explicacion = "enumerate devuelve pares (índice, elemento) al recorrer una lista en Python",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué valor imprime el índice negativo de esta lista?",
		codigo = [[
valores = [3, 5, 7]
print(valores[-1])]],
		opciones = { "Imprimir cinco al interpretar menos uno como primer índice válido.", "Imprimir siete porque menos uno selecciona el último elemento.", "Provocar IndexError porque Python rechaza índices negativos en listas.", "Imprimir tres al convertir el índice negativo automáticamente en cero." },
		correcta = 2,
		explicacion = "En Python, el índice -1 selecciona el último elemento de una lista.",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué elementos imprime este corte de lista en Python?",
		codigo = [[
valores = [1, 2, 3, 4]
print(valores[1:3])]],
		opciones = { "Mostrar únicamente el elemento dos porque el rango incluye el inicio.", "Mostrar los elementos dos, tres y cuatro al incluir ambos límites.", "Mostrar los elementos dos y tres: el límite final no se incluye.", "Mostrar un error de índice porque los cortes requieren límites existentes." },
		correcta = 3,
		explicacion = "El corte incluye el índice inicial 1 y excluye el índice final 3.",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué valores imprime el siguiente ciclo en Python?",
		codigo = [[
for valor in range(3):
    print(valor)]],
		opciones = { "Imprimir uno, dos y tres porque range comienza a contar desde uno.", "Imprimir cero, uno, dos y tres porque range incluye el límite final.", "Imprimir una secuencia vacía porque range requiere un argumento inicial.", "Imprimir cero, uno y dos; range excluye el límite final indicado." },
		correcta = 4,
		explicacion = "range(3) genera 0, 1 y 2, pues el límite superior no se incluye.",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Qué imprime la lista original después de modificar su alias?",
		codigo = [[
original = [1]
alias = original
alias.append(2)
print(original)]],
		opciones = { "Mostrar la lista original intacta porque la asignación copia sus elementos.", "Mostrar únicamente dos porque append reemplaza los elementos anteriores.", "Mostrar una excepción porque dos variables no comparten referencias mutables.", "Mostrar la lista compartida con ambos elementos tras modificar el alias." },
		correcta = 4,
		explicacion = "La asignación crea otro nombre para la misma lista mutable; append modifica ese objeto.",
	},
	{
		tipo = "codigo",
		dificultad = "dificil",
		texto = "¿Cuál es la complejidad promedio de esta búsqueda en un diccionario?",
		codigo = [[
frecuencias = {"a": 2, "b": 1}
print("a" in frecuencias)]],
		opciones = { "Complejidad logarítmica al buscar claves mediante árboles balanceados tradicionales.", "Complejidad lineal al comparar todas las claves almacenadas secuencialmente.", "Complejidad cuadrática al ordenar entradas antes de cada consulta individual.", "Complejidad promedio constante, con colisiones que elevan el peor caso." },
		correcta = 4,
		explicacion = "La búsqueda en diccionarios usa tablas hash y suele ser constante en promedio.",
	},
}

-- regresa una pregunta al azar de la dificultad que se pida
function Banco.ObtenerPregunta(dificultad)
	local candidatas = {}
	for _, pregunta in ipairs(preguntas) do
		if pregunta.dificultad == dificultad then
			table.insert(candidatas, pregunta)
		end
	end

	-- si no hay de esa dificultad regreso nada
	if #candidatas == 0 then
		return nil
	end

	return candidatas[math.random(1, #candidatas)]
end

return Banco