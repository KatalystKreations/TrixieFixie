display_set_gui_size(getCamW(1), getCamH(1))

var margin = 20;
var gui_w = getCamW();

// Top-left
draw_player_hud(
    oPlayer,
    margin,
    margin,
    false
);

// Top-right (mirrored)
draw_player_hud(
    oPlayer_2,
    gui_w - margin,
    margin,
    true
);

if (instance_exists(oPlayer)) {
    var counter_w = sprite_get_width(spr_scrap_count);
    var counter_h = sprite_get_height(spr_scrap_count);
    var counter_x = display_get_gui_width() - margin - counter_w * 0.5;
    var counter_y = display_get_gui_height() - margin - counter_h * 0.5;

    draw_sprite(spr_scrap_count, 0, counter_x, counter_y);

    draw_set_font(fPixel_Med);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_black);
    draw_text(counter_x + 1, counter_y + 1, string(global.player_scraps));
    draw_set_color(c_white);
    draw_text(counter_x, counter_y, string(global.player_scraps));
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1);
}

display_set_gui_size(-1, -1);


