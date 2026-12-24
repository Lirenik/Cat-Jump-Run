draw_set_font(fnt_title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _scale = 0.75; // Масштаб текста: 0.75 = уменьшить на 25% (поставьте 0.6 или 0.8 под свой вкус)

draw_set_color(make_colour_rgb(114, 74, 188)); // тень (сдвигаем чуть меньше под новый масштаб)
draw_text_transformed(644, 244, "CAT!JUMP!RUN!", _scale, _scale, 0);

draw_set_color(make_colour_rgb(255, 196, 16)); // сам текст
draw_text_transformed(640, 240, "CAT!JUMP!RUN!", _scale, _scale, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
