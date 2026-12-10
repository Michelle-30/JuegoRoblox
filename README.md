# JuegoRoblox
Rosa Areli Agustín Antolín
Dayan Michelle Alvarez Arévalo
Irán Macías Moreno
Alexis Jesus Valdes Diaz


Export of functional source code from the Roblox Studio project.

```text
JuegoRoblox/
|-- ReplicatedStorage/
|   `-- Config.lua - Configures timings, points, and minimum players.
|-- ServerScriptService/
|   |-- BancoRespaldo.lua - Fallback question bank.
|   |-- GameManager.server.lua - Manages lobby, quiz rounds, answers, scores, and podium.
|   |-- PreguntasIA.lua - Requests and validates AI-generated question batches.
|   |-- Puntos.lua - Calculates scores, streaks, and rankings.
|   |-- Temas.lua - Defines topics and selects balanced batches without recent repeats.
|   `-- TrenManager.server.lua - Controls the solo train ride, questions, and speed.
|-- StarterPlayer/
|   `-- StarterPlayerScripts/
|       |-- ControlMusica.client.lua - Adjusts music based on player location and toggle.
|       |-- UIPodio.client.lua - Displays the final podium and player result.
|       |-- UIPregunta.client.lua - Displays questions, options, timer, and result.
|       |-- UIPuntos.client.lua - Updates the points interface.
|       |-- UIRanking.client.lua - Displays each round ranking.
|       |-- UIReloj.client.lua - Displays the lobby countdown.
|       `-- UITren.client.lua - Question and answer interface for solo train mode.
`-- Workspace/
    `-- TrenSolitario/
        `-- Meta/
            `-- PortalRegreso/
                `-- TeleportToSpawn.server.lua - Returns players to the spawn point when they touch the portal.
`-- README.md
```
