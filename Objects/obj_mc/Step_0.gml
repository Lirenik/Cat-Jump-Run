if (is_dead) exit;
// 0. Экстренное выталкивание, если хитбокс зацепил край стены при развороте
if (place_meeting(x, y, obj_wall)) {
    if (!place_meeting(x + 2, y, obj_wall)) x += 2;
    else if (!place_meeting(x - 2, y, obj_wall)) x -= 2;
    else if (!place_meeting(x, y - 2, obj_wall)) y -= 2;
}

// 1. Считывание клавиш (A/D или Стрелки, прыжок на Z, рывок на X или Shift)
var _key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var _key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _key_jump = keyboard_check_pressed(ord("Z"));
var _key_jump_release = keyboard_check_released(ord("Z"));
var _key_dash = keyboard_check_pressed(ord("X")) || keyboard_check_pressed(vk_shift);

// 2. Проверка опоры под ногами и касания стен (объявляем сразу, чтобы использовать везде)
var _plat_below = instance_place(x, y + 1, obj_platform);
var _on_plat = (_plat_below != noone) && (bbox_bottom <= _plat_below.bbox_top + 8);
var _on_ground = place_meeting(x, y + 1, obj_wall) || _on_plat;

var _near_wall_right = place_meeting(x + 3, y, obj_wall);
var _near_wall_left = place_meeting(x - 3, y, obj_wall);
var _on_wall = (!_on_ground) && ((_near_wall_right && _key_right) || (_near_wall_left && _key_left));

// 3. Рывок (Dash) и расчет скорости движения
var _move = _key_right - _key_left;

// Восстанавливаем рывок, когда кот стоит на крыше или скользит по стене
if (_on_ground) || (_on_wall) {
    can_dash = true;
}

if (dash_cooldown > 0) dash_cooldown -= 1;

// Запуск рывка
if (_key_dash) && (can_dash) && (dash_timer <= 0) && (dash_cooldown <= 0) {
    can_dash = false;
    dash_timer = 8;
	invuln_timer = 60;     // Неуязвимость длится 14 кадров (8 + 6 кадров запаса после рывка)
    dash_cooldown = 15;
    wall_jump_timer = 0;
    // Проигрываем звук рывка (с легким случайным изменением высоты тона, чтобы не надоедал)
    audio_play_sound(snd_dash, 15, false, 1, 0, random_range(0.95, 1.05));
    if (_move != 0) {
        dash_dir = _move;
    } else {
        dash_dir = sign(image_xscale);
        if (dash_dir == 0) dash_dir = 1;
    }
    
    image_xscale = abs(image_xscale) * dash_dir;
}
// Уменьшаем таймер неуязвимости КАЖДЫЙ КАДР (обязательно снаружи скобок!)
if (invuln_timer > 0) {
    invuln_timer -= 1;
}
// Если активен рывок — летим по прямой, иначе работает обычная физика
if (dash_timer > 0) {
    dash_timer -= 1;
    hsp = dash_dir * dash_spd;
    vsp = 0;
	// Создаем призрак на текущих координатах кота (чуть позади него по глубине depth + 1)
    var _trail = instance_create_depth(x, y, depth + 1, obj_dash_trail);
    _trail.sprite_index = sprite_index; // Копируем текущий спрайт кота
    _trail.image_index = image_index;   // Копируем точный кадр анимации
    _trail.image_xscale = image_xscale; // Копируем направление и размер кота
    _trail.image_yscale = image_yscale;
} else {
    if (wall_jump_timer > 0) {
        wall_jump_timer -= 1;
    } else {
        var _accel = _on_ground ? 0.4 : 0.12;
        hsp = lerp(hsp, _move * walk_spd, _accel);
        
        if (abs(hsp) < 0.1 && _move == 0) hsp = 0;
    }
    
    vsp = vsp + grv;
}
// Проверка подбора кристалла восстановления рывка
var _crystal = instance_place(x, y, obj_dash_crystal);

if (_crystal != noone) && (_crystal.is_active) {
    // Активируем кристалл только если рывок у кота уже потрачен (или идет прямо сейчас)
    if (!can_dash) || (dash_timer > 0) {
        can_dash = true;           // Восстанавливаем рывок!
        dash_cooldown = 0;         // Сбрасываем задержку, чтобы можно было нажать X мгновенно
        
        // Временно отключаем кристалл и запускаем таймер его возрождения
        _crystal.is_active = false;
        _crystal.visible = false;
        _crystal.alarm[0] = _crystal.respawn_time;
    }
}


// 4. Койот-тайм, буфер прыжка и переменная высота прыжка (отключаем во время рывка)
if (dash_timer <= 0) {
    if (_on_ground) {
        coyote_timer = coyote_max;
    } else if (coyote_timer > 0) {
        coyote_timer -= 1;
    }

    if (_key_jump) {
        jump_buffer = jump_buffer_max;
    } else if (jump_buffer > 0) {
        jump_buffer -= 1;
    }

    if (coyote_timer > 0) && (jump_buffer > 0) {
        vsp = jump_spd;
        coyote_timer = 0;
        jump_buffer = 0;
		// Звук обычного прыжка
    audio_play_sound(snd_jump, 15, false, 1, 0, random_range(0.95, 1.05));
    }

    // Обрезаем высоту прыжка при раннем отпускании Z
    if (_key_jump_release) && (vsp < 0) {
        vsp = vsp * 0.5;
    }
}

// 5. Скольжение по стенам и отталкивание (Wall Slide & Wall Jump)
if (!_on_ground && (_near_wall_right || _near_wall_left)) {
    wall_coyote = 6;
    wall_dir = _near_wall_right ? 1 : -1;
} else if (wall_coyote > 0) {
    wall_coyote -= 1;
}

if (dash_timer <= 0) {
    // Плавное торможение при скольжении по стене
    if (_on_wall) && (vsp > 2) {
        vsp = lerp(vsp, 2, 0.3);
    }

    // Прыжок от стены
    if (wall_coyote > 0) && (!_on_ground) && (_key_jump) {
        vsp = jump_spd * 0.95;
        wall_jump_timer = 10;
        wall_coyote = 0;
		// Звук прыжка от стены (чуть звонче обычного за счет тона 1.05..1.15)
    audio_play_sound(snd_jump, 15, false, 1, 0, random_range(1.05, 1.15));
        
        hsp = -wall_dir * (walk_spd * 1.25);
        image_xscale = abs(image_xscale) * (-wall_dir);
    }
}

// 6. Горизонтальные столкновения (стены и торцы крыш)
if (place_meeting(x + hsp, y, obj_wall)) {
    var _step = sign(hsp);
    if (_step != 0) {
        while (!place_meeting(x + _step, y, obj_wall)) {
            x += _step;
        }
    }
    hsp = 0;
    dash_timer = 0; // Останавливаем рывок при ударе о стену
}
x = x + hsp;

// 7. Вертикальные столкновения (крыши obj_wall и балконы obj_platform с допуском 8 пикселей)
if (place_meeting(x, y + vsp, obj_wall)) {
    while (!place_meeting(x, y + sign(vsp), obj_wall)) {
        y = y + sign(vsp);
    }
    vsp = 0;
}

if (vsp > 0) {
    var _plat = instance_place(x, y + vsp, obj_platform);
    if (_plat != noone) {
        if (bbox_bottom <= _plat.bbox_top + 8) {
            y = _plat.bbox_top - (bbox_bottom - y);
            vsp = 0;
        }
    }
}
y = y + vsp;

// 8. Разворот спрайта при обычном движении
if (hsp != 0) && (!_on_wall) && (wall_jump_timer <= 0) && (dash_timer <= 0) {
    image_xscale = abs(image_xscale) * sign(hsp);
}

// 9. Переключение анимаций (MC, spr_mc_walk, spr_mc_jump, spr_mc_wallslide)
if (dash_timer > 0) {
    // Анимация во время рывка
    sprite_index = spr_mc_jump;
    image_index = 2;
    image_speed = 0;
} else if (_on_wall) {
    // Скольжение по стене
    sprite_index = spr_mc_wallslide;
    image_speed = 1;
    image_xscale = abs(image_xscale) * wall_dir;
} else if (!_on_ground) {
    // Полет в воздухе (0-5 взлет, 6-11 падение)
    if (vsp < 0) {
        if (sprite_index != spr_mc_jump) {
            sprite_index = spr_mc_jump;
            image_index = 0;
            image_speed = 1;
        }
        if (image_index >= 5) {
            image_index = 5;
            image_speed = 0;
        }
    } else {
        if (sprite_index != spr_mc_jump || image_index < 6) {
            sprite_index = spr_mc_jump;
            image_index = 6;
            image_speed = 1;
        }
        if (image_index >= 11) {
            image_index = 11;
            image_speed = 0;
        }
    }
} else {
    // На крыше или платформе
    image_speed = 1;
    if (abs(hsp) > 0.2) {
        sprite_index = spr_mc_walk;
    } else {
        sprite_index = MC;
    }
}

// 10. Проверка попадания на шипы или в летящий снаряд
// Условие (dash_timer <= 0) позволяет проскакивать сквозь снаряды во время рывка!
var _hit_projectile = place_meeting(x, y, obj_projectile) && (invuln_timer <= 0);

if (!is_dead) &&(y > room_height + 64) || (place_meeting(x, y, obj_spikes)) || (_hit_projectile) {
    is_dead = true;
    visible = false; // Прячем кота в момент гибели (можно убрать, если хотите, чтобы кот оставался виден)
    hsp = 0;
    vsp = 0;
	// Проигрываем звук поражения (false = не зацикливать)
    audio_play_sound(snd_lose, 20, false);
	// Перезапускаем комнату через 25 кадров (около 0.4 сек, чтобы звук успел проиграться)
    alarm[0] = 25;
}
// Если кот в рывке касается стрелы — стрела разрушается, а кот летит дальше невредимым
if (dash_timer > 0) {
    var _arrow = instance_place(x, y, obj_projectile);
    if (_arrow != noone) {
        instance_destroy(_arrow);
    }
}
