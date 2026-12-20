if owner == other.id exit;
if !active exit;
if friendly exit;
	
with (other) {
	var _already_hit = false;
	for (var i = 0; i < array_length(other.hit_entities); i++) {
		if (other.hit_entities[i] == id) {
			_already_hit = true;
			break;
		}
	}

	if (!_already_hit) {
		// Not hit yet — deal damage
		deal_damage(self, other.damage)
		array_push(other.hit_entities, id);
		attacker = other.owner
	}
}
//Destroy after hit
if (destroy_on_hit){
	effect_create_layer("FX", on_hit_particle, x, y, .5, break_col)
	instance_destroy(self);
}
    