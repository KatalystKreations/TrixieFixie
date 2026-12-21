/// Remove Parts

is_editing = true;
xspd = 0;
yspd = 0;

// Destroy current attached part instances so they don't duplicate
for (var i = 0; i < 4; i++) {
    if (instance_exists(spawned_parts[i])) {
        instance_destroy(spawned_parts[i]);
        spawned_parts[i] = noone;
    }
}
