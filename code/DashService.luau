--!strict
-- Server module. The player's own device moves the character, so a dash feels instant.
-- The server decides whether a dash counts: when it may happen again, and how long nothing can hurt the player.
-- The numbers here are examples, not the ones in the game.
local Players = game:GetService("Players")

local COOLDOWN = 2
local SAFE_TIME = 0.25 -- seconds without damage
local EARLY = 0.1 -- a request may arrive this much early, because connections are never perfectly even

local DashService = {}

local readyAt: { [Player]: number } = {}
local safeUntil: { [Player]: number } = {}

-- Never trust what a client sends. Returns a flat direction of length 1, or nil when the value makes no sense.
function DashService.cleanDirection(value: any): Vector3?
	if typeof(value) ~= "Vector3" then
		return nil
	end
	local flat = Vector3.new(value.X, 0, value.Z)
	local length = flat.Magnitude
	return if length > 0.01 and length < 1000 then flat / length else nil -- NaN fails both tests
end

-- True when the dash counts. An early dash pushes the next one back, so asking faster never gives more dashes.
function DashService.try(player: Player, now: number): boolean
	local ready = readyAt[player] or 0
	if now < ready - EARLY then
		return false
	end
	readyAt[player] = math.max(now, ready) + COOLDOWN
	safeUntil[player] = now + SAFE_TIME
	return true
end

-- Combat code asks this before it takes health away.
function DashService.isProtected(player: Player, now: number): boolean
	return now < (safeUntil[player] or 0)
end

function DashService.start(remote: RemoteEvent)
	remote.OnServerEvent:Connect(function(player: Player, wanted: any)
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local direction = DashService.cleanDirection(wanted)
		if not humanoid or humanoid.Health <= 0 or not direction or not DashService.try(player, os.clock()) then
			return
		end
		-- The others only need to know, so that they can show wind and dust.
		for _, other in Players:GetPlayers() do
			if other ~= player then
				remote:FireClient(other, character, direction)
			end
		end
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		readyAt[player] = nil
		safeUntil[player] = nil
	end)
end

return DashService
