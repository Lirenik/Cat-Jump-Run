var _target_alpha = 0;

if (instance_exists(obj_mc)) {
    // Если кот подошел ближе заданного радиуса — проявляем текст
    if (point_distance(x, y, obj_mc.x, obj_mc.y) < radius) {
        _target_alpha = 1;
    }
}

// Плавное появление и затухание (0.08 — скорость проявления)
alpha = lerp(alpha, _target_alpha, 0.08);
