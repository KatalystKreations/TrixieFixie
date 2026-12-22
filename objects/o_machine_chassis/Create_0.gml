slots = [PART.NONE, PART.NONE, PART.NONE, PART.NONE];
spawned_parts = [noone, noone, noone, noone];
socket_offsets = [];
socket_angles = [];

is_editing = false;

moveDir = 0
face = 1;
xspd = 0;
yspd = 0;
decelerationStart = 0.6
deceleration = 0.6


col_tiles = layer_tilemap_get_id("MainTiles");
getCollisionVars([oWall, col_tiles, o_machine_chassis])
getGravVars(0.35, 15)
player_just_landed = true;

hp = 50
	hit = false;
	hit_flash = false;
	hit_flashTimer = 0;
	hit_flashTime = 10;
sha_add = 0.2
uni_add = shader_get_uniform(shd_Flash, "add")	


/// Break Apart 
function break_apart(){
	// Destroy Attachments
	for (var i = 0; i < 4; i++) {
		if (!exists(spawned_parts[i])){
			continue
		}
		var burst = instance_create_layer(spawned_parts[i].x, spawned_parts[i].y, layer, oScrapBurst, {
			scraps_to_burst: spawned_parts[i].scraps_amount
		})
		instance_destroy(spawned_parts[i])
	}
	
	// Destroy Self
	var burst = instance_create_layer(x, y, layer, oScrapBurst, {
		scraps_to_burst: scraps_amount
	})
	instance_destroy()
}
objectShake_create()


