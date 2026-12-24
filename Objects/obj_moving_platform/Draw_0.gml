var _tile_size = 32;

// Точные индексы для 10-й и 11-й строк (столбцы 34..38 при счете с 1)
var _top_row = [465, 466, 467, 468, 469];
var _bot_row = [513, 514, 515, 516, 517];

for (var _col = 0; _col < 5; _col++) {
    var _draw_x = bbox_left + (_col * _tile_size);
    
    // Рисуем верхний ряд
    draw_tile(ts_1, _top_row[_col], 0, _draw_x, bbox_top);
    
    // Рисуем нижний ряд
    draw_tile(ts_1, _bot_row[_col], 0, _draw_x, bbox_top + _tile_size);
}
