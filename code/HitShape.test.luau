--!strict
-- Tests for HitShape. Put both ModuleScripts next to each other, then run this in the Command Bar:
--   require(path.to["HitShape.test"])()
local HitShape = require(script.Parent.HitShape)

local LOOK = Vector3.new(0, 0, -1) -- facing north
local SWING: HitShape.Pattern = { shape = "cone", range = 10, arc = 45, width = 0 }
local THRUST: HitShape.Pattern = { shape = "line", range = 10, arc = 0, width = 1 }

local function body(x: number, z: number, radius: number?): HitShape.Body
	return { position = Vector3.new(x, 0, z), bottom = -3, top = 3, radius = radius or 1 }
end

return function()
	local passed, failed = 0, 0
	local function test(name: string, got: boolean, want: boolean)
		if got == want then
			passed += 1
		else
			failed += 1
			warn(`FAIL: {name}`)
		end
	end
	local function hit(target: HitShape.Body, pattern: HitShape.Pattern): boolean
		return HitShape.touches(Vector3.zero, LOOK, target, pattern)
	end

	test("swing hits straight ahead", hit(body(0, -8), SWING), true)
	test("swing misses behind", hit(body(0, 8), SWING), false)
	test("swing misses out of range", hit(body(0, -12), SWING), false)
	test("a wide body is hit at its skin", hit(body(0, -12, 3), SWING), true)
	test("swing misses to the side", hit(body(8, 0), SWING), false)
	test("swing hits a wide body at the edge of the cone", hit(body(6, -4, 2), SWING), true)
	test("swing misses a thin body at the same place", hit(body(6, -4, 0.5), SWING), false)
	test("thrust hits straight ahead", hit(body(0, -9), THRUST), true)
	test("thrust misses what a swing would hit", hit(body(5, -6), THRUST), false)
	test("the swing does hit it", hit(body(5, -6), SWING), true)
	test("a body that touches you is always hit", hit(body(0, 1.5), SWING), true)
	test("a body far above is missed", HitShape.touches(Vector3.new(0, 20, 0), LOOK, body(0, -2), SWING), false)

	print(`HitShape: {passed} passed, {failed} failed`)
	return failed == 0
end
