// 1. Select Socket with Directional Inputs
getControls()
if (keyboard_check_pressed(up))    active_socket = SOCKET.Top;
if (keyboard_check_pressed(right)) active_socket = SOCKET.Right;
if (keyboard_check_pressed(down))  active_socket = SOCKET.Bottom;
if (keyboard_check_pressed(left))  active_socket = SOCKET.Left;

// 2. Cycle Available Parts (e.g., Q / E keys)
if (keyboard_check_pressed(ord("F"))) {
    selected_part = (selected_part + 1) mod PART.COUNT;
    if (selected_part == PART.NONE) selected_part = PART.SPRING;
}

// 3. Attach / Remove Part in Active Socket (e.g., Spacebar)
if (keyboard_check_pressed(vk_shift)) {
    // Toggle off if pressing on the same part, otherwise assign new part
    if (slots[active_socket] == selected_part) {
        slots[active_socket] = PART.NONE;
    } else {
        slots[active_socket] = selected_part;
    }
}

// 4. Confirm & Spawn Final Machine (e.g., Enter)
if (keyboard_check_pressed(vk_space)) {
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
