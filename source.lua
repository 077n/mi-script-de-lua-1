local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRoot = character:WaitForChild("HumanoidRootPart")
local button = script.Parent

local flying = false
local flySpeed = 50
local bodyGyro, bodyVelocity

button.Text = "Volar"

button.MouseButton1Click:Connect(function()
	if not flying then
		flying = true
		button.Text = "Dejar de volar"

		bodyGyro = Instance.new("BodyGyro")
		bodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
		bodyGyro.P = 3000
		bodyGyro.CFrame = humanoidRoot.CFrame
		bodyGyro.Parent = humanoidRoot

		bodyVelocity = Instance.new("BodyVelocity")
		bodyVelocity.Velocity = Vector3.zero
		bodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
		bodyVelocity.Parent = humanoidRoot

		while flying do
			task.wait()
			bodyGyro.CFrame = workspace.CurrentCamera.CFrame
			bodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * flySpeed
		end
	else
		flying = false
		button.Text = "Volar"
		if bodyGyro then bodyGyro:Destroy() end
		if bodyVelocity then bodyVelocity:Destroy() end
	end
end)
