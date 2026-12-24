// Размеры невидимого квадрата в центре экрана (в пикселях)
var _box_w = 60; // Ширина зоны, где камера стоит на месте
var _box_h = 50; // Высота зоны

// Получаем текущие размеры и координаты камеры
var _cam = view_camera[0];
var _cam_w = camera_get_view_width(_cam);
var _cam_h = camera_get_view_height(_cam);
var _cam_x = camera_get_view_x(_cam);
var _cam_y = camera_get_view_y(_cam);

// Вычисляем центр камеры
var _center_x = _cam_x + _cam_w / 2;
var _center_y = _cam_y + _cam_h / 2;

// Целевая позиция камеры (изначально равна текущей)
var _target_x = _cam_x;
var _target_y = _cam_y;

// Проверяем выход кота за левую или правую границу квадрата
if (x < _center_x - _box_w / 2) {
    _target_x = x + _box_w / 2 - _cam_w / 2;
} else if (x > _center_x + _box_w / 2) {
    _target_x = x - _box_w / 2 - _cam_w / 2;
}

// Проверяем выход кота за верхнюю или нижнюю границу квадрата
if (y < _center_y - _box_h / 2) {
    _target_y = y + _box_h / 2 - _cam_h / 2;
} else if (y > _center_y + _box_h / 2) {
    _target_y = y - _box_h / 2 - _cam_h / 2;
}

// Не даем камере выходить за пределы комнаты
_target_x = clamp(_target_x, 0, room_width - _cam_w);
_target_y = clamp(_target_y, 0, room_height - _cam_h);

// Плавное перемещение камеры (0.1 — скорость сглаживания, 1 — жесткая привязка)
var _smooth = 0.15;
camera_set_view_pos(_cam, lerp(_cam_x, _target_x, _smooth), lerp(_cam_y, _target_y, _smooth));
