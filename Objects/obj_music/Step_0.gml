// Навигация назад по клавише Escape
if (keyboard_check_pressed(vk_escape)) {
    if (room == rm_menu) {
        // Если мы в главном меню — закрываем игру
        game_end();
    } 
    else if (room == rm_levels) {
        // Если мы в выборе уровней — возвращаемся в главное меню
        room_goto(rm_menu);
    } 
    else {
        // Если мы на любом из уровней (level1..level10) — возвращаемся в выбор уровней
        room_goto(rm_levels);
    }
}
