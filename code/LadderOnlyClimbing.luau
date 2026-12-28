--!strict
-- Client module. Low-poly rock has many small edges, and Roblox takes them for rungs: characters start climbing the walls.
-- So climbing is off, except next to a real ladder. Give ladder parts the tag "Ladder", then call start() once.
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local REACH = 7 -- studs from the ladder

local LadderOnlyClimbing = {}

function LadderOnlyClimbing.isNearLadder(position: Vector3): boolean
	for _, ladder in CollectionService:GetTagged("Ladder") do
		if ladder:IsA("BasePart") then
			local offset = ladder.CFrame:PointToObjectSpace(position)
			local sideways = Vector2.new(offset.X, offset.Z).Magnitude
			if sideways < REACH and math.abs(offset.Y) < ladder.Size.Y / 2 + REACH then
				return true
			end
		end
	end
	return false
end

function LadderOnlyClimbing.start()
	task.spawn(function()
		while true do
			local character = Players.LocalPlayer.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			if character and humanoid then
				local allowed = LadderOnlyClimbing.isNearLadder(character:GetPivot().Position)
				if humanoid:GetStateEnabled(Enum.HumanoidStateType.Climbing) ~= allowed then
					humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, allowed)
				end
			end
			task.wait(0.1)
		end
	end)
end

return LadderOnlyClimbing
