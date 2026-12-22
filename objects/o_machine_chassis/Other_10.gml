/// Spawns the Parts - User Event

for (var i = 0; i < 4; i++) {
    var _sx = x + socket_offsets[i][0];
    var _sy = y + socket_offsets[i][1];
    var _obj = noone;
    
    switch (slots[i]) {
        case PART.SPRING: _obj = oJumpPad; break;
        case PART.FAN:    _obj = oFloatingPlatform_sml;    break;
        case PART.WHEELS: _obj = o_part_Wheels; break;
        case PART.MAGNET: _obj = o_part_Magentic; break;
        case PART.SAW: 	  _obj = o_part_Saw; break;
        case PART.THRUSTER:	  _obj = o_part_Thruster; break;
    }
    
    if (_obj != noone) {
        var _inst = instance_create_layer(_sx, _sy, layer, _obj);
		_inst.parent_chassis = id; // Link part back to this chassis
        _inst.image_angle = socket_angles[i];
		_inst.socket_index = i; // Tell the part WHICH socket it's on (TOP, RIGHT, BOTTOM, LEFT)

        spawned_parts[i] = _inst;
    }
}
