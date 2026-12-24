draw_set_colour(make_colour_rgb(114, 74, 188));
draw_rectangle(x1, y1, x1 + w, y1 + h, false);

draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_colour(c_white);
draw_text(640, y1 + h / 2, "НАЧАТЬ");

draw_set_halign(fa_left);
draw_set_valign(fa_top);