if (state == "cooldown") {
    // Ждем между выстрелами на 1-м кадре (индекс 0)
    image_index = 0;
    image_speed = 0;
    timer -= 1;
    
    if (timer <= 0) {
        state = "charging";
        image_speed = 1; // Запускаем анимацию натяжения тетивы
    }
}
else if (state == "charging") {
    // Как только анимация дошла до 3-го кадра (индекс 2) — останавливаем её
    if (image_index >= 2) {
        image_index = 2;
        image_speed = 0;
        state = "holding";
        timer = hold_time; // Запускаем задержку перед выстрелом
    }
}
else if (state == "holding") {
    // Арбалет замер на 3-м кадре перед выстрелом
    timer -= 1;
    
       if (timer <= 0) {
        // --- МОМЕНТ ВЫСТРЕЛА ---
        image_index = 3; // 4-й кадр (спуск тетивы)
         // Проигрываем звук выстрела арбалета (false = не зацикливать)
        audio_play_sound(snd_crossbow_shoot, 15, false);
        
        // Слегка сдвигаем точку появления стрелы вперед к кончику арбалета (например, на 16 пикселей вдоль ствола)
        var _spawn_x = x + lengthdir_x(16, image_angle);
        var _spawn_y = y + lengthdir_y(16, image_angle);
        
        // Создаем стрелу и задаем ей направление, совпадающее с поворотом арбалета
        var _proj = instance_create_depth(_spawn_x, _spawn_y, depth - 1, obj_projectile);
        _proj.direction = image_angle;   // Стрела летит ровно туда, куда смотрит арбалет
        _proj.speed = proj_spd;
        _proj.image_angle = image_angle; // Спрайт стрелы поворачивается параллельно арбалету
        
        state = "shooting";
        timer = 10;
    }
}
else if (state == "shooting") {
    timer -= 1;
    if (timer <= 0) {
        state = "cooldown";
        timer = cooldown_time;
    }
}
