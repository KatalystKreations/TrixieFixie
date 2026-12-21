if just_spawned exit;
	
global.player_scraps++
playsound(sndPickupScrapFull)
instance_destroy()