corners = []
	
direction = 45
for (var i = 0; i < 4; i++) {
	var _dist = 3*aBLOCK
	var _x = x+lengthdir_x(_dist, direction)
	var _y = y+lengthdir_y(_dist, direction)
	
	var _corner = instance_create_depth(_x, _y, depth, oParticleSimCorner, {parent: id, number: i})
		array_push(corners, _corner)

	direction += 90
}
direction = 0


var 
_x1 = corners[0].x,
_y1 = corners[0].y,
_x2 = corners[2].x,
_y2 = corners[2].y
var _p = particleAreaStream(psLightRayDust, 2, _x1, _y1, _x2, _y2)
particleEmitterPause(_p.system, _p.emitter, _p.type)
particleEmitterResume(_p.system, _p.emitter, _p.type, 2, _x1, _y1, _x2, _y2)

