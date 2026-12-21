// Step Event of obj_spring_pad
if (cooldown > 0) cooldown--;

squishCurvex.step()
squishCurvey.step()

launch_angle = image_angle+90;      // 90 = straight up, 45 = up-right, 135 = up-left

if (place_meeting(x,y-1,oPlayer_par)) {
	squishCurvex.start(anim_squish, 20)
	squishCurvey.start(anim_squish, 20, 1, 1)
}
var vx = squishCurvex.curve_value
var vy = squishCurvey.curve_value
if squishCurvex.curve_value {
	image_yscale = vy
	image_xscale = vx
}


with (oEntity) {
	#region Jump Pads
		var _spring = instance_place(x, y + 1, oJumpPad);
		if (_spring == noone) _spring = instance_place(x + sign(xspd), y, oJumpPad);
		
		if (_spring != noone && _spring.cooldown <= 0) {
			// 1. Calculate total incoming speed (magnitude of the velocity vector)
			var _incoming_spd = point_distance(0, 0, xspd, yspd);
			
			// 2. Apply multiplier and enforce min/max limits
			var _final_spd = clamp(_incoming_spd * _spring.momentum_mult, _spring.min_launch_spd, _spring.max_launch_spd);
			
			// 3. Convert speed + angle into new xspd and yspd
			xspd = lengthdir_x(_final_spd, _spring.launch_angle);
			yspd = lengthdir_y(_final_spd, _spring.launch_angle);
			
			// 4. Trigger cooldown and switch player state
			_spring.cooldown = 10;
			state_to(stateLaunch);
		}
		
	#endregion
}