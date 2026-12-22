if (!instance_exists(parent_chassis)) exit;
drive_dir = parent_chassis.face;

switch (socket_index) {
    
    // 1. Placed on BOTTOM: Drive along the floor
    case SOCKET.Bottom:
        // Check if wheels are touching ground (replace o_solid with your ground/wall object)
        if (place_meeting(x, y + 2, collision)) {
            parent_chassis.xspd = move_spd * drive_dir;
            parent_chassis.yspd = 0;
        } else {
            // Apply gravity if in mid-air
            parent_chassis.yspd += 0.3;
        }
        break;

    // 2. Placed on RIGHT or LEFT: Climb walls vertically
    case SOCKET.Right:
    case SOCKET.Left:
        var _wall_check = (socket_index == SOCKET.Right) ? 2 : -2;
        if (place_meeting(x + _wall_check, y, collision)) {
            parent_chassis.xspd = 0;
            parent_chassis.yspd = -move_spd; // Climb upward along the wall
        } else {
            parent_chassis.yspd += 0.3; // Fall if no wall to grip
        }
        break;

    // 3. Placed on TOP: Upside-down / Ceiling drive
    case SOCKET.Top:
        if (place_meeting(x, y - 2, collision)) {
            parent_chassis.xspd = move_spd * drive_dir;
            parent_chassis.yspd -= parent_chassis.grav;
        } else {
            // Wheels are facing the sky on the ground—apply gravity, no horizontal drive
            parent_chassis.xspd = 0;
            parent_chassis.yspd += 0.3;
        }
        break;
}
