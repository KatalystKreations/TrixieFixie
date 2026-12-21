

if (is_editing) exit; // Pause movement

getGrav()
getCollisions()
decelerate(0.6)
objectShake_step()
// Apply movement (e.g., if o_part_wheels sets parent_chassis.hsp = 2)
x += xspd;
y += yspd;

var _player_on_top = instance_place(x, y - yspd - 1, oPlayer_par);
if (_player_on_top != noone) {
	_player_on_top.x += xspd
	_player_on_top.y += yspd
}

// Sync all attached part positions to the chassis
for (var i = 0; i < 4; i++) {
    if (instance_exists(spawned_parts[i])) {
        spawned_parts[i].x = x + socket_offsets[i][0];
        spawned_parts[i].y = y + socket_offsets[i][1];
    }
}



#region Getting Hit 

if (hit)
{
	hit = false;
	hit_flashTimer = hit_flashTime
}
if (hit_flashTimer)
{
	hit_flashTimer--
	hit_flash = true
}else 
{
	hit_flash = false;
}

if (hp <= 0 ) {
	break_apart() // Break Apart
}
#endregion

