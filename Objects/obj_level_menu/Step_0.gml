if (mouse_check_button_pressed(mb_left))
{
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);
    
    // Кнопка "НАЗАД"
    if (point_in_rectangle(mx, my, 40, 40, 240, 110)) room_goto(rm_menu);
    
    // Проверяем клик по любому из 10 квадратов выбора уровня
    for (var i = 0; i < 10; i++)
    {
        var bx = 260 + (i mod 5) * 160;
        var by = 250 + (i div 5) * 160;
        
        // Проверяем попадание курсора внутрь квадрата (bx, by, bx + 120, by + 120)
        if (point_in_rectangle(mx, my, bx, by, bx + 120, by + 120))
        {
            // Собираем имя комнаты: "level1", "level2", ..., "level10"
            var _room = asset_get_index("Level" + string(i + 1));
            if (room_exists(_room)) room_goto(_room);
        }
    }
}
