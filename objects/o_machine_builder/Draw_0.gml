// 1. Draw translucent chassis preview
draw_sprite_ext(spr_chassis, 0, x, y, 1, 1, 0, c_aqua, 0.6);

// 2. Loop through all 4 sockets
for (var i = 0; i < 4; i++) {
    var _sx = x + socket_offsets[i][0];
    var _sy = y + socket_offsets[i][1];
    
    // Highlight the active socket ring
    var _col = (i == active_socket) ? c_yellow : c_white;
    draw_circle_color(_sx, _sy, 5, _col, _col, true);
    
    if (slots[i] != PART.NONE) {
        // Draw already-attached part (solid ghost)
        draw_sprite_ext(spr_parts, slots[i], _sx, _sy, 1, 1, socket_angles[i], c_white, 0.85);
    } else if (i == active_socket) {
        // Draw faint preview of the currently cycled part inside the empty active socket
        draw_sprite_ext(spr_parts, selected_part, _sx, _sy, 1, 1, socket_angles[i], c_yellow, 0.35);
    }
}

// 3. Draw Cycling Indicator Badge above the builder
var _ui_x = x;
var _ui_y = y - 74;
var _is_new_machine = !instance_exists(target_chassis);
var _build_cost = get_machine_build_cost(slots, original_slots, _is_new_machine);
var _can_afford = global.player_scraps >= _build_cost;

// Draw small background box & current part icon
draw_set_alpha(0.75);
draw_rectangle_color(_ui_x - 60, _ui_y - 22, _ui_x + 60, _ui_y + 22, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1.0);

draw_sprite_ext(spr_parts, selected_part, _ui_x - 42, _ui_y - 8, 0.5, 0.5, 0, c_white, 1);

// Draw Part Name & Cost text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
var _label = get_part_name(selected_part) + " (" + string(get_part_cost(selected_part)) + ")";
draw_text_transformed(_ui_x + 12, _ui_y - 8, _label, 0.5, 0.5, 0);

draw_set_color(_can_afford ? c_white : c_red);
draw_text_transformed(_ui_x, _ui_y + 9, "Cost " + string(_build_cost) + "  Have " + string(global.player_scraps), 0.5, 0.5, 0);

// Reset alignment so other text in your game isn't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
