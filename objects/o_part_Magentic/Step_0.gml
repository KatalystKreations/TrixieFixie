if (!instance_exists(parent_chassis)) exit;

var _range = range;
var _pull_spd = mag_attract_force;

// Direction the magnet is facing based on its socket (0=Right, 90=Up, 180=Left, 270=Down)
var _face_dir = (socket_index == SOCKET.Right) ? 0 :
                ((socket_index == SOCKET.Top)   ? 90 :
                ((socket_index == SOCKET.Left)  ? 180 : 270))

// Get all object types tagged "metal"
var _metal_objects = global.metal_objects

for (var i = 0; i < array_length(_metal_objects); i++) {
    var _obj = _metal_objects[i];
    
    // Loop through active instances of each tagged object
    with (_obj) {
        // Skip self so a machine doesn't pull itself
        if (id == other.parent_chassis) continue;
        
        var _dist = point_distance(x, y, other.x, other.y);
        var _dir_to_target = point_direction(other.x, other.y, x, y);
        
        // Check if within range and roughly in front of the magnet's cone (60-degree arc)
        if (_dist < _range && abs(angle_difference(_face_dir, _dir_to_target)) < 60) {
            
            // Check if this metal object is anchored (default to false if not defined)
            var _anchored = variable_instance_exists(id, "mag_anchored") ? mag_anchored : false;
            
            if (_anchored) {
                // Pull the MACHINE toward the heavy metal wall/ceiling
                var _pull_dir = point_direction(other.parent_chassis.x, other.parent_chassis.y, x, y);
                other.parent_chassis.xspd += lengthdir_x(0.4, _pull_dir);
                other.parent_chassis.yspd += lengthdir_y(0.4, _pull_dir);
            } else {
                // Pull the LIGHT object (scrap, enemy, crate) toward the magnet
                var _attract_dir = point_direction(x, y, other.x, other.y);
                x += lengthdir_x(_pull_spd, _attract_dir);
                y += lengthdir_y(_pull_spd, _attract_dir);
            }
        }
    }
}
