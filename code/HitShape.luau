--!strict
-- Does a weapon swing touch a body? Pure geometry: no parts, no physics, so it is fast and easy to test.
-- Seen from above. Every body is an upright cylinder, so a big enemy can be hit at its skin, not only at its middle.
local HitShape = {}

export type Body = { position: Vector3, bottom: number, top: number, radius: number }
-- shape "cone": within `arc` degrees to either side (a swing)
-- shape "line": within `width` studs of the line ahead (a thrust)
export type Pattern = { shape: "cone" | "line", range: number, arc: number, width: number }

local TOUCHING = 1 -- a body this close is hit whichever way the attacker faces

-- Straight distance from a point to the surface of the body. 0 when inside it.
function HitShape.distance(origin: Vector3, body: Body): number
	local dx, dz = body.position.X - origin.X, body.position.Z - origin.Z
	local flat = math.max(0, math.sqrt(dx * dx + dz * dz) - body.radius)
	local up = math.clamp(origin.Y, body.bottom, body.top) - origin.Y
	return math.sqrt(flat * flat + up * up)
end

-- `look` must be flat (Y = 0) and of length 1.
function HitShape.touches(origin: Vector3, look: Vector3, body: Body, pattern: Pattern): boolean
	local distance = HitShape.distance(origin, body)
	if distance > pattern.range then
		return false
	elseif distance <= TOUCHING then
		return true
	end

	local up = math.clamp(origin.Y, body.bottom, body.top) - origin.Y
	local reach = math.sqrt(pattern.range * pattern.range - up * up) -- what is left of the range at that height
	local dx, dz = body.position.X - origin.X, body.position.Z - origin.Z
	local ahead = dx * look.X + dz * look.Z
	local side = math.abs(dx * look.Z - dz * look.X)

	-- Offset from the middle of the body to the nearest point of the pattern.
	local a, s
	if pattern.shape == "line" then
		a, s = ahead - math.clamp(ahead, 0, reach), math.max(0, side - pattern.width)
	else
		local arc = math.rad(math.clamp(pattern.arc, 0, 180))
		if math.atan2(side, ahead) <= arc then
			return true -- the middle is inside the cone, and the range was checked above
		end
		-- The nearest point lies on the edge of the cone, so a wide body is hit before its middle is.
		local edgeA, edgeS = math.cos(arc), math.sin(arc)
		local along = math.clamp(ahead * edgeA + side * edgeS, 0, reach)
		a, s = ahead - edgeA * along, side - edgeS * along
	end
	return a * a + s * s <= body.radius * body.radius
end

return HitShape
