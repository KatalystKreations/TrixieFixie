
enum PART {
    NONE,
    SPRING,
    FAN,
    WHEELS,
	MAGNET,
    SAW,
    THRUSTER,
    COUNT
}

enum SOCKET {
    Top,
    Right,
    Bottom,
    Left
}

// Helper function to get part cost
function get_part_cost(_part) {
    switch (_part) {
        case PART.SPRING: return 5;
        case PART.FAN:    return 5;
        case PART.WHEELS: return 5;
        case PART.MAGNET: return 10;
        case PART.SAW: 	  return 10;
        case PART.THRUSTER:	  return 15;
        default:          return 0;
    }
}

function get_chassis_cost() {
    return 5;
}

function get_machine_build_cost(_slots, _original_slots, _is_new_machine) {
    var _cost = _is_new_machine ? get_chassis_cost() : 0;

    for (var i = 0; i < array_length(_slots); i++) {
        if (_slots[i] != PART.NONE && (_is_new_machine || _slots[i] != _original_slots[i])) {
            _cost += get_part_cost(_slots[i]);
        }
    }

    return _cost;
}

function get_part_name(_part) {
    switch (_part) {
        case PART.SPRING: return "Spring";
        case PART.FAN:    return "Fan";
        case PART.WHEELS: return "Wheels";
        case PART.MAGNET: return "MAGNET";
        case PART.SAW: 	  return "Saw";
        default:          return "None";
    }
}
