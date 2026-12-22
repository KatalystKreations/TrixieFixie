// 4 directional slots holding the assigned PART enum
slots = [PART.NONE, PART.NONE, PART.NONE, PART.NONE];
original_slots = [PART.NONE, PART.NONE, PART.NONE, PART.NONE];
original_scrap_value = 0;

// Pixel offsets from the chassis center for [TOP, RIGHT, BOTTOM, LEFT]
socket_offsets = [
    [0, -35],   // TOP,
    [35, 0],    // RIGHT,  
    [0, 35],    // BOTTOM,
    [-35, 0]    // LEFT
];

// Auto-rotation angles for each socket so parts face outward
socket_angles = [0, 270, 180, 90]

active_socket = SOCKET.Top;
selected_part = PART.SPRING; // Current part ready to attach

target_chassis = noone; // Holds the chassis ID if editing an existing machine


face = 1



