
repeat (irandom_range (min_scraps_to_burst, (min_scraps_to_burst ? min_scraps_to_burst+4 : 0))) {
	
	fire_projectile_dir(x, y, irandom(360), o_Scrap, irandom_range(2, 3), 0)
	
}


instance_destroy()