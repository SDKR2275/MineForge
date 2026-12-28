--!strict
-- Client module. Keys that players can change, with Roblox's Input Action System.
-- Game code asks for an action ("Dash"), never for a key. Changing a key then means changing one InputBinding.
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

export type Action = { key: Enum.KeyCode, gamepad: Enum.KeyCode? }

local RebindableKeys = {}

local context: InputContext?

local function bind(action: InputAction, name: string, key: Enum.KeyCode)
	local binding = Instance.new("InputBinding")
	binding.Name = name
	binding.KeyCode = key
	binding.Parent = action
end

-- actions: { Dash = { key = Enum.KeyCode.Q, gamepad = Enum.KeyCode.ButtonB }, ... }
function RebindableKeys.start(actions: { [string]: Action }, onPressed: (action: string) -> ())
	-- A ScreenGui that stays: loose children of PlayerGui are cleared on every respawn.
	local holder = Instance.new("ScreenGui")
	holder.Name = "RebindableKeys"
	holder.ResetOnSpawn = false

	local made = Instance.new("InputContext")
	made.Parent = holder
	for name, info in actions do
		local action = Instance.new("InputAction")
		action.Name = name
		action.Type = Enum.InputActionType.Bool
		bind(action, "Keyboard", info.key)
		if info.gamepad then
			bind(action, "Gamepad", info.gamepad)
		end
		action.Pressed:Connect(function()
			if not UserInputService:GetFocusedTextBox() then -- not while typing in the chat
				onPressed(name)
			end
		end)
		action.Parent = made
	end
	context = made
	holder.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Gives an action another key. Returns false when another action already uses that key.
function RebindableKeys.setKey(name: string, key: Enum.KeyCode): boolean
	local all = context
	local action = all and all:FindFirstChild(name)
	if not all or not action then
		return false
	end
	for _, other in all:GetChildren() do
		local binding = other:FindFirstChild("Keyboard")
		if other ~= action and binding and binding:IsA("InputBinding") and binding.KeyCode == key then
			return false
		end
	end
	local own = action:FindFirstChild("Keyboard")
	if own and own:IsA("InputBinding") then
		own.KeyCode = key
	end
	return true
end

return RebindableKeys
