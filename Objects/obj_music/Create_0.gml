current_music = noone; // Переменная для хранения текущего трека
// Создаем массив на 10 уровней
if (!variable_global_exists("level_completed")) {
    global.level_completed = array_create(10, false);
    
    // Открываем файл сохранения (если его ещё нет — GameMaker вернет значения по умолчанию: 0)
    ini_open("save.ini");
    
    for (var _i = 0; _i < 10; _i++) {
        // Читаем прогресс для каждого уровня (1 = пройден, 0 = нет)
        var _saved = ini_read_real("Progress", "level_" + string(_i + 1), 0);
        global.level_completed[_i] = (_saved == 1);
    }
    
    ini_close(); // Обязательно закрываем файл после чтения!
}