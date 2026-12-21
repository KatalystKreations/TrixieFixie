/// Drop off load

// Check for nearby enemies
var nearArry = []
var enemyCap = 3;
with (oEnemy_par) {
	if (distance_to_object(other) <= (5*aBLOCK) ) {
		array_push(nearArry, self);
	}
}
if (array_length(nearArry) < enemyCap){
	dropping = true;
	loaded = false;
	alarm[0] = aSECOND*2;
}
else {
	alarm[2] = aSECOND*2;
}	

