// Не тратим ресурсы на отрисовку, если текст полностью прозрачный
if (alpha > 0.01) {
    draw_set_font(fnt_menu); // Используем ваш пиксельный шрифт (или другой подходящий)
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(alpha);
    
    // Темная подложка/тень (со сдвигом на 2 пикселя), чтобы белый текст читался на любом фоне
    draw_set_colour(c_black);
    draw_text(x + 2, y + 2, hint_text);
    
    // Основной текст подсказки
    draw_set_colour(c_white);
    draw_text(x, y, hint_text);
    
    // Обязательно возвращаем настройки рисования в исходное состояние!
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
