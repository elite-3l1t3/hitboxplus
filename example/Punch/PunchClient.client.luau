--!strict
-- EXAMPLE (optional). LocalScript inside the "Punch" Tool (StarterPack > Punch).
-- Tool.Activated works on mouse, touch and gamepad without extra input code.
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HitboxPlus = require(ReplicatedStorage:WaitForChild("HitboxPlus"))
local remote = ReplicatedStorage:WaitForChild("HitboxPlusPunch") :: RemoteEvent

local tool = script.Parent :: Tool
local COOLDOWN = 0.45
local last = 0

tool.Activated:Connect(function()
	local now = os.clock()
	if now - last < COOLDOWN then
		return
	end
	last = now
	-- tell the server WHEN we saw the others, so it can rewind their hitboxes
	remote:FireServer(HitboxPlus.Client.GetViewTime())
end)
