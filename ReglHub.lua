local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera

-- GUI yarat
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Momo şəkli
local image = Instance.new("ImageLabel")
image.Parent = gui
image.Size = UDim2.new(1,0,1,0)
image.Position = UDim2.new(0,0,0,0)
image.BackgroundTransparency = 1
image.Visible = false
image.Image = "rbxassetid://7169311984"

-- Qorxulu səs
local sound = Instance.new("Sound")
sound.Parent = gui
sound.SoundId = "rbxassetid://138128854"
sound.Volume = 8

-- Kamera titrəmə
local function shakeCamera()
	local original = camera.CFrame
	for i = 1,25 do
		camera.CFrame = original * CFrame.new(
			math.random(-4,4)/10,
			math.random(-4,4)/10,
			0
		)
		task.wait(0.02)
	end
	camera.CFrame = original
end

-- Jumpscare funksiyası
local function jumpscare()
	image.Visible = true
	sound:Play()
	shakeCamera()
	task.wait(2)
	image.Visible = false
end

-- 5 saniyə gözlə
task.wait(5)
jumpscare()
