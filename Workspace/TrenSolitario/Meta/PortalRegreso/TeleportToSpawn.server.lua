local portal = script.Parent
local teleportando = {}

portal.Touched:Connect(function(parte)
	local personaje = parte:FindFirstAncestorOfClass("Model")
	local humanoide = personaje and personaje:FindFirstChildOfClass("Humanoid")
	local raiz = personaje and personaje:FindFirstChild("HumanoidRootPart")
	if not humanoide or humanoide.Health <= 0 or not raiz or teleportando[personaje] then
		return
	end

	local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
	if not spawn then
		warn("No se encontro SpawnLocation para el PortalRegreso")
		return
	end

	teleportando[personaje] = true
	personaje:PivotTo(spawn.CFrame + Vector3.new(0, 4, 0))
	task.delay(1.5, function()
		teleportando[personaje] = nil
	end)
end)
