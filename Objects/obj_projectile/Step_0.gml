

// Если снаряд врезался в твердую крышу (obj_wall) или улетел за край комнаты — уничтожаем его
if (place_meeting(x, y, obj_wall)) || (y > room_height + 32) || (x < -32) || (x > room_width + 32) {
    instance_destroy();
}
