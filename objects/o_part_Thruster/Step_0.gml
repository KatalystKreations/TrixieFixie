if (!instance_exists(parent_chassis)) exit;

switch (socket_index) {
    
    // 1. Placed on BOTTOM:
    case SOCKET.Bottom:
                    parent_chassis.yspd -= thrust_power;
        break;

    // 2. Placed on RIGHT or LEFT: 
    case SOCKET.Right:
		            parent_chassis.xspd -= thrust_power;
		
		break;
    case SOCKET.Left:
					parent_chassis.xspd += thrust_power;
		
		break;

    // 3. Placed on TOP: 
    case SOCKET.Top:
                    parent_chassis.yspd += thrust_power;
        break;
}

var _dist = 25
var _angle = image_angle+90
particle(psThruster, x+lengthdir_x(_dist, _angle), y+lengthdir_y(_dist, _angle))