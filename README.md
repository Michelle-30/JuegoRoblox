# Quizland Programación

Videojuego educativo desarrollado en Roblox Studio con lenguaje Luau. Permite reforzar fundamentos de lógica y programación mediante preguntas generadas de forma dinámica con inteligencia artificial, ofreciendo un modo competitivo multijugador y un modo solitario sobre rieles.

## Integrantes del equipo

- Rosa Areli Agustín Antolín
- Dayan Michelle Alvarez Arévalo
- Irán Macías Moreno
- Alexis Jesus Valdes Diaz

## Estructura del proyecto

- JuegoRoblox/
  - ReplicatedStorage/
    - Config.lua — Configura los tiempos de cada ronda, los puntajes por acierto y el mínimo de jugadores para iniciar una partida.
  - ServerScriptService/
    - BancoRespaldo.lua — Almacena un banco local de preguntas de programación por si falla la conexión con la inteligencia artificial.
    - GameManager.server.lua — Administra la sala de espera, las rondas de preguntas, la validación de respuestas, los puntajes y el podio final.
    - PreguntasIA.lua — Solicita y valida los lotes de preguntas nuevas generadas por la inteligencia artificial.
    - Puntos.lua — Calcula los puntajes acumulados, las rachas de respuestas correctas y la clasificación.
    - Temas.lua — Define los temas de programación y selecciona lotes equilibrados evitando repetir preguntas recientes.
    - TrenManager.server.lua — Controla el recorrido del tren en modo solitario, el envío de preguntas durante el trayecto y la velocidad del carrito.
  - StarterPlayer/
    - StarterPlayerScripts/
      - ControlMusica.client.lua — Ajusta la música de fondo según la ubicación del jugador y permite activarla o silenciarla.
      - UIPodio.client.lua — Muestra en pantalla el podio final y los resultados individuales al concluir la partida.
      - UIPregunta.client.lua — Muestra la tarjeta de cada pregunta, las cuatro opciones de respuesta, el temporizador y el resultado.
      - UIPuntos.client.lua — Actualiza en tiempo real el marcador de puntos del jugador.
      - UIRanking.client.lua — Muestra la tabla de posiciones al finalizar cada ronda.
      - UIReloj.client.lua — Muestra la cuenta regresiva en la sala de espera antes de iniciar.
      - UITren.client.lua — Controla la interfaz de preguntas y respuestas exclusiva para el modo solitario sobre el tren.
  - Workspace/
    - TrenSolitario/
      - Meta/
        - PortalRegreso/
          - TeleportToSpawn.server.lua — Regresa al jugador al punto de inicio cuando llega a la meta y toca el portal de regreso.
  - README.md — Documento informativo con la descripción del proyecto, los integrantes y la función de cada archivo.
