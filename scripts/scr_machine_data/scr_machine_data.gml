
enum PART {
    NONE,
    SPRING,
    FAN,
    WHEELS,
    SAW,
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
        case PART.WHEELS: return 10;
        case PART.SAW: 	  return 10;
        default:          return 0;
    }
}

function get_part_name(_part) {
    switch (_part) {
        case PART.SPRING: return "Spring";
        case PART.FAN:    return "Fan";
        case PART.WHEELS: return "Wheels";
        case PART.SAW: 	  return "Saw";
        default:          return "None";
    }
}
