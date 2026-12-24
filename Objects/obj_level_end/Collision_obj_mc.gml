// Получаем имя текущей комнаты (например, "level1" .. "level10")
var _rname = room_get_name(room);

// Убираем слово "level" (первые 5 символов) и превращаем остаток в число (1..10)
var _num_str = string_delete(_rname, 1, 5);
var _lvl_index = real(_num_str) - 1; // Вычитаем 1, так как индексы массива идут с 0 до 9

// Отмечаем уровень пройденным
if (_lvl_index >= 0 && _lvl_index < 10) {
    global.level_completed[_lvl_index] = true;
	// Записываем прохождение этого уровня на диск
    ini_open("save.ini");
    ini_write_real("Progress", "level_" + string(_lvl_index + 1), 1);
    ini_close(); // Обязательно закрываем файл, чтобы изменения сохранились!
}

audio_play_sound(snd_level_end, 20, false);
room_goto(rm_levels); 