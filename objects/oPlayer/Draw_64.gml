var margin = 0;

margin += 20;
draw_text(200, margin, string(xspd));

margin += 20;
draw_text(200, margin, string(face));

margin += 20;
draw_text(200, margin, string(moveDir));

// Scraps Count
display_set_gui_size(getCamW(), getCamH())
draw_text(getCamMidX(), getCamMidY(), string(global.player_scraps))

display_set_gui_size(-1, -1)