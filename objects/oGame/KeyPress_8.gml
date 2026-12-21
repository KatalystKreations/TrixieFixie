global.player_scraps = global.player_scraps_at_room_start;
room_restart()
set_gamestate(GAMESTATE.PLAYING)

if keyboard_check(vk_space)
	game_restart()

