local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local sala = workspace:WaitForChild("Sala")
local musica = SoundService:WaitForChild("MusicaFondo")
if not sala:IsA("Model") then
	error("Workspace.Sala debe ser un Model para calcular su bounding box")
end
if not musica:IsA("Sound") then
	error("SoundService.MusicaFondo debe ser un Sound")
end

local salaCFrame, salaSize = sala:GetBoundingBox()
local margenHorizontal = 1.5
local margenVertical = 4
local silenciada = false
local objetivoActual
local tweenActual

local function estaEnSala(root)
	local posicion = salaCFrame:PointToObjectSpace(root.Position)
	return math.abs(posicion.X) <= salaSize.X * 0.5 + margenHorizontal
		and math.abs(posicion.Z) <= salaSize.Z * 0.5 + margenHorizontal
		and posicion.Y >= -salaSize.Y * 0.5 - margenVertical
		and posicion.Y <= salaSize.Y * 0.5 + margenVertical
end

local function actualizarMusica()
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local dentro = root ~= nil and estaEnSala(root)
	local objetivo = (silenciada or dentro) and 0 or 0.35
	if objetivo == objetivoActual then
		return
	end
	objetivoActual = objetivo
	if tweenActual then
		tweenActual:Cancel()
	end
	if objetivo > 0 and not musica.Playing then
		if musica.TimePosition > 0 then
			musica:Resume()
		else
			musica:Play()
		end
	end
	tweenActual = TweenService:Create(musica, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Volume = objetivo })
	tweenActual.Completed:Connect(function(estado)
		if estado == Enum.PlaybackState.Completed and objetivoActual == 0 then
			musica:Pause()
		end
	end)
	tweenActual:Play()
end
local playerGui = player:WaitForChild("PlayerGui")
local anterior = playerGui:FindFirstChild("ControlMusicaGUI")
if anterior then
	anterior:Destroy()
end
local gui = Instance.new("ScreenGui")
gui.Name = "ControlMusicaGUI"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.Parent = playerGui

local boton = Instance.new("TextButton")
boton.Name = "AlternarMusica"
boton.AnchorPoint = Vector2.new(1, 0)
boton.Position = UDim2.new(1, -16, 0, 12)
boton.Size = UDim2.fromOffset(38, 38)
boton.BackgroundColor3 = Color3.fromRGB(18, 22, 33)
boton.BackgroundTransparency = 0.58
boton.BorderSizePixel = 0
boton.Font = Enum.Font.GothamMedium
boton.TextSize = 8
boton.TextWrapped = true
boton.TextColor3 = Color3.fromRGB(235, 238, 245)
boton.Text = "Music\nON"
boton.AutoButtonColor = true
boton.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = boton
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Transparency = 0.86
stroke.Thickness = 1
stroke.Parent = boton

boton.Activated:Connect(function()
	silenciada = not silenciada
	boton.Text = silenciada and "Music\nOFF" or "Music\nON"
	actualizarMusica()
end)

while script.Parent do
	actualizarMusica()
	task.wait(0.25)
end
