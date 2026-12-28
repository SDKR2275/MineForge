--!strict
-- A small timing game in the style of the hammer step: a ring closes, and you strike when it meets the circle.
-- This is a simple example written for this showcase. The rules in the game are different.
--
-- The point is the structure. The rules know nothing about parts, screens or the clock. They only move forward in small
-- steps of equal length, so 30 and 240 frames per second give the same result, and a test can play it without a screen.
local TimingRing = {}

local SLICE = 1 / 120 -- seconds per step

export type Game = {
	time: number,
	left: number, -- time that is not used yet, always less than one slice
	pressed: boolean, -- a press that no slice has seen yet
	ring: number, -- 1 = wide open, 0 = closed
	target: number, -- where the ring should be when you strike
	speed: number, -- how much the ring closes per second
	score: number?, -- 0 to 1, or nil while the game is still going
}

function TimingRing.new(target: number, speed: number): Game
	return { time = 0, left = 0, pressed = false, ring = 1, target = target, speed = speed, score = nil }
end

local function step(game: Game)
	if game.score then
		return
	end
	game.time += SLICE
	game.ring = math.max(0, 1 - game.time * game.speed)
	if game.pressed then
		game.score = math.clamp(1 - math.abs(game.ring - game.target) * 4, 0, 1)
	elseif game.ring <= 0 then
		game.score = 0 -- too late
	end
end

-- Call this every frame. A press waits for the next slice, because a very short frame may not contain one.
function TimingRing.update(game: Game, deltaTime: number, pressed: boolean)
	game.pressed = game.pressed or pressed
	game.left += math.min(deltaTime, 0.25) -- after a long freeze, do not play everything at once
	while game.left >= SLICE do
		game.left -= SLICE
		step(game)
		game.pressed = false
	end
end

return TimingRing
