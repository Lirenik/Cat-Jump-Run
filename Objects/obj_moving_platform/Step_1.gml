timer += move_spd;

// Вычисляем новую позицию с помощью синуса (плавное замедление на краях маршрута)
var _target_x = start_x + sin(timer) * move_x;
var _target_y = start_y + sin(timer) * move_y;

// Считаем, на сколько пикселей платформа сдвинулась за этот кадр
var _dx = _target_x - x;
var _dy = _target_y - y;

// Проверяем, стоит ли кот сверху на этой платформе прямо сейчас
if (instance_exists(obj_mc)) {
    var _cat_on_top = place_meeting(x, y - 2, obj_mc) && (obj_mc.bbox_bottom <= bbox_top + 8) && (obj_mc.vsp >= 0);
    
    if (_cat_on_top) {
        // Двигаем кота по горизонтали вместе с платформой (если на пути нет стены)
        if (!place_meeting(obj_mc.x + _dx, obj_mc.y, obj_wall)) {
            obj_mc.x += _dx;
        }
        
        // Если платформа едет вверх или вниз, удерживаем кота на её поверхности
        if (!place_meeting(obj_mc.x, obj_mc.y + _dy, obj_wall)) {
            obj_mc.y += _dy;
        }
    }
}

// Перемещаем саму платформу
x = _target_x;
y = _target_y;
