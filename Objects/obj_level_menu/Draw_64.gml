draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_colour(c_white);
draw_text(640, 150, "ВЫБOР УРOВНЯ");

for (var i = 0; i < 10; i++)
{
    var bx = 260 + (i mod 5) * 160;
    var by = 250 + (i div 5) * 160;
    draw_set_colour(make_colour_rgb(114, 74, 188));
    draw_rectangle(bx, by, bx + 120, by + 120, false);
    draw_set_colour(c_white);
    draw_text(bx + 60, by + 60, string(i + 1));
	// Если уровень пройден — рисуем звезду по центру над цифрой (или в верхнем углу квадрата)
    if (variable_global_exists("level_completed") && global.level_completed[i]) {
        // Вариант 1: звезда прямо над цифрой внутри квадрата (bx + 60, by + 22)
        draw_sprite(spr_star, 0, bx + 60, by + 22);
	}
}

draw_set_colour(make_colour_rgb(114, 74, 188));
draw_rectangle(40, 40, 240, 110, false);
draw_set_colour(c_white);
draw_text(140, 75, "НАЗАД");

draw_set_halign(fa_left);
draw_set_valign(fa_top);