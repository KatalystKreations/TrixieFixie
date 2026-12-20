
draw_self()

var
	_x = 0, 
	_y = 0, 
	_xs = 1.27, 
	_ys = 1.32, 
	_frames = 2 
	spawn_hitbox(
		_x, 
		_y, 
		damage, 
		_frames, 
		_xs, 
		_ys,
		5,
		true,
		exists(parent_chassis) ? parent_chassis : id
	)