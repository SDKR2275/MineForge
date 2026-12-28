--!strict
-- Client module. A short version of the game's sound system, built from Roblox's audio objects instead of Sound:
--
--   AudioPlayer -> AudioEmitter  ~air~  AudioListener -> AudioReverb -> AudioFader -> AudioDeviceOutput
--
-- Wires connect them. A fader is one volume slider, and the reverb gives the cave its echo.
local SoundService = game:GetService("SoundService")

local GROUP = "World" -- only listeners of the same group hear an emitter

local SoundGraph = {}

local folder: Folder?
local fader: AudioFader?
local reverb: AudioReverb?

local function wire(from: Instance, to: Instance)
	local item = Instance.new("Wire")
	item.SourceInstance = from
	item.TargetInstance = to
	item.Parent = from
end

function SoundGraph.start()
	if folder then
		return
	end
	local home = Instance.new("Folder")
	home.Name = "SoundGraph"
	home.Parent = SoundService

	local output = Instance.new("AudioDeviceOutput")
	output.Parent = home
	local volume = Instance.new("AudioFader")
	volume.Parent = home
	local room = Instance.new("AudioReverb")
	room.Bypass = true -- no echo in the open air
	room.Parent = home
	local ears = Instance.new("AudioListener")
	ears.AudioInteractionGroup = GROUP
	ears.Parent = workspace.CurrentCamera -- the world is heard from the camera

	wire(ears, room)
	wire(room, volume)
	wire(volume, output)
	folder, fader, reverb = home, volume, room
end

-- 0 to 1, for a slider in the settings.
function SoundGraph.setVolume(value: number)
	if fader then
		fader.Volume = math.clamp(value, 0, 1)
	end
end

-- 0 = in the open, 1 = in a big cave.
function SoundGraph.setEcho(amount: number)
	if reverb then
		reverb.Bypass = amount <= 0
		reverb.DecayTime = 1 + 1.5 * amount
	end
end

-- Plays a sound once from a part. It gets quieter with distance and is silent at `range` studs.
function SoundGraph.playAt(assetId: number, part: BasePart, range: number)
	if not folder then
		return
	end
	local emitter = Instance.new("AudioEmitter")
	emitter.AudioInteractionGroup = GROUP
	emitter:SetDistanceAttenuation({ [range * 0.2] = 1, [range * 0.5] = 0.3, [range] = 0 })
	emitter.Parent = part

	local player = Instance.new("AudioPlayer")
	player.Asset = `rbxassetid://{assetId}`
	player.Parent = folder
	wire(player, emitter)

	player.Ended:Once(function()
		player:Destroy()
		emitter:Destroy()
	end)
	player:Play()
end

return SoundGraph
