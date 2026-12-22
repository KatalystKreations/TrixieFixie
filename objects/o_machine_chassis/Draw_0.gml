// Flash white on hit
	var _col = c_white;
	if (hit_flash){
		draw_one_glow(0.5, _col)
		shader_set(shd_Flash);
	}
	// Allow shader to affect
	shader_set_uniform_f(uni_add, sha_add, 0)
	
// Draw Self and Reset Flash
	draw_self()
	shader_reset();
	sha_add = 1


if yspd > maxGravSpd/2 {
	draw_line_colour(bbox_left, bbox_bottom, bbox_right, bbox_bottom, c_red, c_fuchsia)
}