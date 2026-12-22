// 1. Select Socket with Directional Inputs
getControls()
getGPcontrols()
if (upKey and not ltBtn)    active_socket = SOCKET.Top;
if (rightKey) active_socket = SOCKET.Right;
if (downKey)  active_socket = SOCKET.Bottom;
if (leftKey)  active_socket = SOCKET.Left;




// 2a. Cycle Available Parts (Right)
if (keyboard_check_pressed(ord("F")) || rbBtn_pressed) {
    selected_part = (selected_part + 1) mod PART.COUNT;
    if (selected_part == PART.NONE) selected_part = PART.SPRING;
}
// 2b. Cycle Available Parts (Left)
if ( lbBtn_pressed) {
    selected_part--
	if (selected_part <= PART.NONE ) selected_part = PART.COUNT-1; // loop back to end
    if (selected_part == PART.NONE) selected_part = PART.SPRING;
}

// 3. Attach / Remove Part in Active Socket (e.g., Spacebar)
if (keyboard_check_pressed(vk_shift) || ltBtn_pressed) {
    // Toggle off if pressing on the same part, otherwise assign new part
    if (slots[active_socket] == selected_part) {
        slots[active_socket] = PART.NONE;
    } else {
        slots[active_socket] = selected_part;
    }
}

// 4. Confirm & Spawn Final Machine (e.g., Enter)
if (keyboard_check_pressed(vk_space) || rtBtn_pressed) {
    var _is_new_machine = !instance_exists(target_chassis);
    var _build_cost = get_machine_build_cost(slots, original_slots, _is_new_machine);

    if (global.player_scraps >= _build_cost) {
        var _machine = noone;

        if (!_is_new_machine) {
            // Reuse the existing chassis
            _machine = target_chassis;
            _machine.is_editing = false;
        } else {
            // Create a brand-new chassis
            _machine = instance_create_layer(x, y, layer, o_machine_chassis);
        }

        // Apply updated layout and spawn the new parts
        array_copy(_machine.slots, 0, slots, 0, 4);
        _machine.socket_offsets = socket_offsets;
        _machine.socket_angles = socket_angles;
        _machine.face = face;

        with (_machine) event_user(0);

        global.player_scraps -= _build_cost;
    }
	instance_destroy(); // Close builder
}

// Destroy Machine instantly and return scraps
if (mouse_check_button_pressed(mb_left) || aBtnPressed || bBtn) {
    if (instance_exists(target_chassis)) {
        target_chassis.is_editing = false;

        spawn(oScrapBurst, x, y, depth, {
            scraps_to_burst: original_scrap_value
        });

        instance_destroy(target_chassis);
    }

    instance_destroy(); // Close builder
}
