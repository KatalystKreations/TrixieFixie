// Store the starting position
ystart_pos = y; 
target_y = ystart_pos;

// Customization settings
sink_distance *= aBLOCK;  // How many pixels it sinks
sink_speed /= 10;    // Sinking smoothness (0 to 1)
return_speed = 0.025; // Returning smoothness (0 to 1)


target_x = face == RIGHT ? xstart + moveDist : xstart - moveDist
xspd = 0;
is_resting = false;